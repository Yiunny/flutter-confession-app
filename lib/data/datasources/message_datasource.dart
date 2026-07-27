import '../../domain/entities/message_entity.dart';

class MessageDataSource {
  List<MessageEntity> getMessages() {
    return [
      MessageEntity(content: "Hi bé iuuuuuuu..."),
      MessageEntity(content: ":33333"),
      MessageEntity(content: "Hôm nay là một ngày rất đặc biệt của hai đứa mình"),
      MessageEntity(content: "Anh đã nghĩ mãi... liệu có nên nói điều này hong, òi hong bik nói seo zới bé...."),
      MessageEntity(content: "Nhưng cúi cùng thì ngày này cũm đến òi..."),
      MessageEntity(
        content: "Gửi bé, thế giới nhỏ bé nhưng lại là tất cả của anh.\n\n"
            "Tròn hai năm kể từ ngày đôi mình chính thức bước chung một con đường, anh mới nhận ra thời gian trôi nhanh đến mức nào, nhưng tình cảm anh dành cho bé thì mỗi ngày lại càng thêm sâu đậm.\n\n"
            "Người ta hay nói thế gian ngoài kia rộng lớn, xô bồ và nhiều chông gai lắm, nhưng bé đừng sợ, vì đã có anh ở ngay đây rồi. Dù cho ngoài kia bão táp mưa sa, hay cuộc đời có đôi lúc khắc nghiệt, anh hứa sẽ luôn là bức tường vững chắc nhất, dùng tất cả những gì mình có để che chở và không để bất cứ điều gì làm tổn thương cô gái của anh.\n\n"
            "Bé cứ việc an nhiên làm một người bé nhỏ, yên bình cuộn tròn trong vòng tay anh, còn cả thế giới này, cứ để anh lo.\n\n"
            "Chúc mừng kỷ niệm hai năm của chúng mình. Anh yêu bé, một tình yêu duy nhất, kiên định và mãi mãi.\n\n"
            "Cuối cùng... bé đồng ý típ tục ik cùng anh zà yêu anh nhìu hưn nhoaaaaaaaa!!! 💖",
      )
    ];
  }
}