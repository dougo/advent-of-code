require_relative '../util'

class FulminatingFarmland
  COLORS = 'roygbv'
  REARRANGED_COLORS = 'rvbgyo'

  attr :pos

  def reset!
    @pos = 0
  end

  def travel!(color)
    newpos = COLORS.index(color)
    distance = newpos - pos
    distance += COLORS.length if distance <= 0
    @pos = newpos
    distance
  end

  def distance_traveled(program)
    reset!
    program.chars.sum { travel!(_1) }
  end

  def rearranged_distance_traveled(program)
    rearranged_program = program.chars.sort_by { REARRANGED_COLORS.index(_1) }.join
    distance_traveled(rearranged_program)
  end
end

if defined? DATA
  input = DATA.read.chomp
  obj = FulminatingFarmland.new
  puts obj.distance_traveled(input)
  puts obj.rearranged_distance_traveled(input)
end

__END__
bvboobvrobrovvvyvrorovrobrooyvvyboorbybbyrrorvoorobboryorbyrvvvbovvboovvrobrovooyrvbvboorrvvyybvvrobyroyrrvvvorobororrrobvyovobyryrroovvorobooyororoyoooryrbvobroyyoovorrbroryryoyvbvoryvvovvoovoryooorbvorryoovvvovoooyoyrvoyybvoboooorrrbrborrrrroyoooryvorryyvrvrovvvorovorvorrrrroyroyobvvvobryyovyyrrbyrbyorrrooyryyoovobbrrooovorovvbbbrrboovybvyoyrrorobobvrbvoorroyoorrvrrrvrvrooroorvvrobvvoobvvoovyvyyorrobvrovyroovovovrorvvorbvovbrovvrorovoryvvoorvovrrovbvbbyvbrborrrborbvrbrorvovrrbrvrvrvoorbbvrobvobvoroorrooorbrovoobooybobvvbyyrvovvrvrvoovoroobrrrryovrooyrvvrryrvrrrovovoborvyvbooooooryroybryrovvyobrboboorvryyvbobvrrrooroovbybbvorobboooryobvorovroorrvroyobvvoovobooooroyoyovrboobovrvybyrroryoryyyooovvyoovrrroyovvobvobvrvbvbbvbvvroyboororooyrvvorrvyybyrorovyrvooorrovbovybboovrboovvvrvborrorvvrorobvrboybovvoobvvoovyryryyyorvrvovvbrvovbvybbvvvbrvvovvvorbbrorrryvrbooyybyoovrvbyvboovorvbborvoobvoovrrvrvrrbrvbbovryrbvvooovroorovroyborbrrorvyvrrbbrbvvrrvyobryovrbyvrrrooo
