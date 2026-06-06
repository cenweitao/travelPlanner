import Foundation
import SwiftUI

enum SampleData {
    static let sensojiID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-111111111111")!
    static let uenoID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-222222222222")!
    static let shibuyaSkyID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-333333333333")!
    static let daikanyamaID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-444444444444")!
    static let tsukijiID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-555555555555")!
    static let coffeeID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-666666666666")!
    static let meijiID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-777777777777")!
    static let odaibaID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-888888888888")!
    static let ginzaID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-999999999999")!
    static let wukangID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-AAAAAAAAAAAA")!
    static let nanjingRoadID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-BBBBBBBBBBBB")!
    static let museumID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-CCCCCCCCCCCC")!
    static let disneyID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-DDDDDDDDDDDD")!
    static let westBundID = UUID(uuidString: "0A9A8A50-04F2-4F87-A2F1-EEEEEEEEEEEE")!

    static func ticketDate(month: Int, day: Int) -> Date {
        Calendar(identifier: .gregorian).date(from: DateComponents(year: 2026, month: month, day: day))!
    }

    static func gallery(_ seed: String) -> [String] {
        [
            "https://picsum.photos/seed/\(seed)-1/960/720",
            "https://picsum.photos/seed/\(seed)-2/960/720",
            "https://picsum.photos/seed/\(seed)-3/960/720"
        ]
    }

    static func sections(_ items: [(String, String)]) -> [PlaceStorySection] {
        items.map { PlaceStorySection(title: $0.0, body: $0.1) }
    }

    static func longDetail(_ paragraphs: [String]) -> String {
        paragraphs.joined(separator: "\n\n")
    }

    static let places: [DestinationPlace] = [
        DestinationPlace(
            id: disneyID,
            name: "上海迪士尼度假区",
            city: "上海",
            imageURL: "https://p11-flow-imagex-sign.byteimg.com/labis/image/af5d8f1933c41090ab4083c232d7f05d~tplv-a9rns2rl98-pc_smart_face_crop-v1:489:367.image?lk3s=8e244e95&rcl=20260525182129D92496EA2E16C0E25964&rrcfp=cee388b0&x-expires=2095064495&x-signature=QrchnvcAmI%2B4%2FyRVdyO8%2FXMnNMw%3D",
            galleryImageURLs: gallery("shanghai-disney"),
            category: .nature,
            summary: "适合亲子和情侣的一整天主题乐园行程。",
            detail: longDetail([
                "上海迪士尼度假区更适合把它当成“一整天完整体验”，而不是只抓几个最红项目匆匆离开。园区真正的乐趣，不仅在项目本身，也在于不同主题区域的空间氛围、巡游、演出、夜间灯光和一整天情绪逐步升高的过程。只要预期放对，体验通常会比单纯拼打卡数量更好。",
                "实际安排行程时，最好一早入园，把热门项目、用餐和休息节奏都提前想好。这样到了下午和傍晚，体力不会一下子被抽空，晚上也更有余裕去看演出和烟花。特别是亲子同行时，如果没有预留休息和补给时间，后半段的体验很容易因为排队和疲劳被拉低，所以“留白”在这里其实很重要。",
                "节假日和热门周末的排队波动通常比较大，因此越早做准备越划算。你不一定需要追求把所有项目玩完，但最好明确自己最在意的部分是什么：是项目、演出、拍照还是夜间气氛。只要目标清晰，再加上一点时间管理，迪士尼通常会成为很强的一段旅行记忆。"
            ]),
            storySections: sections([
                ("适合怎么玩", "迪士尼更适合把预期放在完整体验而不是打卡数量上。挑几个最想玩的项目、留一段逛园区和看演出的时间，通常会比纯冲项目更舒服。"),
                ("时间安排", "如果准备看夜间演出和烟花，最好从早上就进园，午后适当留出休息。这样晚上不会在体力最差的时候错过最精彩的部分。"),
                ("入园提醒", "节假日和热门周末排队会明显增长，提前准备好预约策略会省很多时间。带小朋友同行的话，也建议提前预估午睡和用餐节奏。")
            ]),
            openHours: "8:30 - 21:30",
            recommendedDuration: "全天",
            address: "中国上海市浦东新区川沙新镇黄赵路 310 号",
            rating: 5,
            latitude: 31.1447,
            longitude: 121.6570,
            tags: ["亲子", "乐园", "全天"],
            tips: ["热门项目建议优先预约", "节假日排队时间波动较大"],
            nearbyTransit: ["地铁11号线迪士尼站（步行约8分钟）", "度假区接驳巴士站：园区外可换乘", "出租车上下客区：高峰需排队"]
        ),
        DestinationPlace(
            id: nanjingRoadID,
            name: "南京路步行街",
            city: "上海",
            imageURL: "https://p6-flow-imagex-sign.byteimg.com/labis/image/63ff3213f0aab352c8800cf38f0c2e4f~tplv-a9rns2rl98-pc_smart_face_crop-v1:368:276.image?lk3s=8e244e95&rcl=20260525182338EA50F8BF504277DE28AB&rrcfp=cee388b0&x-expires=2095064626&x-signature=W5PyaCEMzng%2Fr2gOu94lk6FD%2FuA%3D",
            galleryImageURLs: gallery("nanjing-road"),
            category: .landmark,
            summary: "适合逛街、看夜景和感受上海繁华氛围的经典路线。",
            detail: longDetail([
                "南京路步行街像是上海商业气氛最集中、最直接的一条展示面。你在这里几乎不需要刻意寻找“热闹感”，因为品牌、人流、灯光、街景和声音会同时把那种繁华氛围推到面前。对于第一次来上海的人来说，这是一条很容易快速建立城市印象的经典路线。",
                "它的好逛之处在于功能非常明确：白天适合购物、走主线、串联人民广场到外滩一带；夜晚则更适合看霓虹、拍照和感受商圈密度。若把它和外滩放在一起安排，会构成一条非常顺的夜景路线，前半段是商业街的热闹，后半段则是江边和历史建筑的开阔，两种城市表情对比很鲜明。",
                "需要注意的是，热门时段这里的人流量确实不小，所以最好别把节奏排得太满。与其一口气走完整条街再赶下一站，不如留出一些停顿时间，看看橱窗、找个合适的位置观察人流，或者顺路拐进旁边街道换一下节奏。这样逛下来，会比纯任务式购物更有体验感。"
            ]),
            storySections: sections([
                ("街区体验", "南京路步行街更像是城市热度最集中的一条展示带。品牌密度高、人流大、夜间霓虹也很完整，如果你想快速感受上海的商业氛围，这里很直观。"),
                ("什么时候去", "白天更适合购物和走完整条路线，夜间更适合拍照和看灯光。第一次来可以把它和外滩串成一条顺路的夜景线。"),
                ("实用提醒", "节假日和周末晚间会比较拥挤，想轻松一些可以选工作日傍晚。步行距离不短，建议给这条路线预留足够体力。")
            ]),
            openHours: "全天",
            recommendedDuration: "2 小时",
            address: "中国上海市黄浦区南京东路步行街",
            rating: 4.6,
            latitude: 31.2344,
            longitude: 121.4753,
            tags: ["步行街", "夜景", "购物"],
            tips: ["晚间更有氛围", "步行距离较长，建议穿舒适鞋"],
            nearbyTransit: ["地铁2号线南京东路站（步行约3分钟）", "地铁10号线南京东路站（步行约3分钟）", "公交河南中路南京东路站：多路公交覆盖"]
        ),
        DestinationPlace(
            id: museumID,
            name: "上海博物馆东馆",
            city: "上海",
            imageURL: "https://p3-flow-imagex-sign.byteimg.com/labis/image/8d3de7c6e798d93bda02fcc438b43773~tplv-a9rns2rl98-pc_smart_face_crop-v1:512:384.image?lk3s=8e244e95&rcl=20260525182856AED1D4E724CBE1D4C47D&rrcfp=cee388b0&x-expires=2095064942&x-signature=jWPwZHAJ7HNmtkltXpQU7NamROI%3D",
            galleryImageURLs: gallery("shanghai-museum-east"),
            category: .culture,
            summary: "展陈空间现代、动线清晰，适合安排半天看展。",
            detail: longDetail([
                "上海博物馆东馆最适合认真排进半天计划，而不是当作一段随手经过的室内备选。它的优势在于空间充足、展陈节奏明确，你不必在过于拥挤的环境里匆忙看完重点内容，反而能比较从容地在不同展厅之间切换，把注意力真正放到展品和叙事上。",
                "如果你的行程刚好遇到降雨、升温，或者前一天已经走了很多户外路线，这里会是非常稳定的一站。室内观展能让体力消耗明显降下来，也有助于把整趟旅行的节奏重新拉稳。相比把它看成“天气不好时的将就方案”，更准确地说，它本身就值得单独安排，因为看展体验的完整度足够高。",
                "建议出发前先看一下当期专题展，把最想看的部分先标记出来。东馆体量不小，如果完全随缘逛，很容易在某一层停留过久，后面反而来不及细看。给自己留两到三个小时会比较合理，中间也可以在公共区域适当休息，让信息吸收节奏更舒服。"
            ]),
            storySections: sections([
                ("观展感受", "东馆整体空间宽敞，观展动线比较明确，适合把看展这件事认真排进半天计划里。比起匆匆路过，这里更适合沉浸式慢看。"),
                ("适合什么天气", "如果你在上海遇到降雨、升温或不想长时间暴走，博物馆会是非常稳定的选择。室内体验完整，也能自然把行程节奏拉稳。"),
                ("参观建议", "建议提前看一下当期专题展，把最想看的展厅先标出来。否则容易在大体量空间里逛太久，导致后面行程压缩。")
            ]),
            openHours: "10:00 - 18:00",
            recommendedDuration: "2 - 3 小时",
            address: "中国上海市浦东新区丁香路 1952 号",
            rating: 4.8,
            latitude: 31.2177,
            longitude: 121.5440,
            tags: ["博物馆", "看展", "雨天备选"],
            tips: ["建议提前预约", "看展时长容易超预期，别把后续行程排太满"],
            nearbyTransit: ["地铁2号线上海科技馆站（步行约10分钟）", "地铁18号线迎春路站（步行约12分钟）", "公交丁香路民生路站：多路公交可换乘"]
        ),
        
        DestinationPlace(
            id: sensojiID,
            name: "豫园",
            city: "上海",
            imageURL: "https://picsum.photos/seed/yuyuan-shanghai/320/320",
            galleryImageURLs: gallery("yuyuan-shanghai"),
            category: .landmark,
            summary: "老城厢里最经典的园林景点之一，适合作为上海初印象。",
            detail: longDetail([
                "豫园最值得慢慢看的地方，不只是大家熟悉的九曲桥和湖心亭，而是整座园林在老城厢空间里形成的层层递进感。你会先被入口附近的人流和热闹氛围包围，但只要真正走进园内，视线会逐渐被回廊、窗洞、水面和假山切分，节奏也自然慢下来。这种从城市喧闹切到园林静气的反差，是豫园最有记忆点的体验。",
                "如果是第一次来上海，豫园非常适合作为认识这座城市的起点。这里既有传统江南园林的空间美感，也和城隍庙、老城厢街巷、本帮点心等生活场景连在一起，所以它不是孤立的景点，而像是一段完整城市气质的入口。你可以在园内看建筑细节，也可以在出园之后继续顺着周边街区感受老上海与现代游客动线交织的状态。",
                "实际游览时建议至少留出一个半小时，别只把它当成拍照打卡点。可以先走主线看亭台楼阁和水景，再回头找一些小尺度的借景窗、石桥转角和植物层次。阴天或上午光线柔和的时候，建筑纹理和人物照片都会更耐看；如果节假日前来，最好尽量早到，这样能在相对舒适的节奏里把细节看完整。"
            ]),
            storySections: sections([
                ("景点亮点", "豫园最迷人的地方在于传统园林空间被压缩在老城街巷之中，穿过曲桥、水池、亭台和假山时，步行节奏会自然慢下来。相比只拍地标式打卡，这里更适合边走边看建筑细节。"),
                ("推荐逛法", "建议把豫园和周边城隍庙、美食街一起安排成半天路线。上午先看园林与湖心亭，中午再转去老城厢补一顿点心或本帮小吃，路线最顺。"),
                ("拍照建议", "九曲桥、窗洞、飞檐和水面倒影都很适合构图。阴天反而会让传统建筑的层次更稳定，人物照可以尽量选择靠近回廊或借景窗的位置。")
            ]),
            openHours: "9:00 - 16:30",
            recommendedDuration: "1.5 - 2 小时",
            address: "中国上海市黄浦区福佑路 168 号",
            rating: 4.7,
            latitude: 31.2273,
            longitude: 121.4926,
            tags: ["园林", "拍照", "老城厢"],
            tips: ["建议上午前往，拍照和步行体验更舒适", "节假日人流较大，可与城隍庙错峰安排"],
            nearbyTransit: ["地铁10号线豫园站（步行约6分钟）", "地铁14号线豫园站（步行约6分钟）", "公交新北门站：多路公交可换乘"]
        ),
        DestinationPlace(
            id: uenoID,
            name: "世纪公园",
            city: "上海",
            imageURL: "https://p3-flow-imagex-sign.byteimg.com/isp-i18n-media/image/64735579a817bcd83195f9650554e53d~tplv-a9rns2rl98-pc_smart_face_crop-v1:440:330.image?lk3s=8e244e95&rcl=20260525182651FE098343DF6525423F07&rrcfp=cee388b0&x-expires=2095064816&x-signature=pD9kO2e6DIVtP%2FnEDB6U%2FhE7HrU%3D",
            galleryImageURLs: gallery("century-park-shanghai"),
            category: .nature,
            summary: "湖景、草坪和城市绿地结合得很舒服，适合慢节奏散步。",
            detail: longDetail([
                "世纪公园更像是上海城市节奏里的一块缓冲区，它的吸引力不来自某一个必须打卡的单点，而来自大面积草坪、开阔湖景、成排树荫和可持续停留的步行感。很多城市公园适合快速经过，但世纪公园更适合真正把脚步放慢，在不同路径里切换视角，看人群、看水面、看树影，也看城市高楼在远处若隐若现。",
                "如果你的前一站已经是商圈、展馆或者观景台，来这里会很容易感受到情绪上的放松。亲子、骑行、晨跑、野餐、轻摄影都可以在同一个园区里成立，而且不会互相打扰。它的空间尺度足够大，所以哪怕周末游客不少，也通常不会显得特别拥挤，这一点对想保留舒适感的短途行程很重要。",
                "游玩时不一定要追求把整个园区一次走完，更建议把湖边步道、草坪和树荫较多的区域串成一条自己的线。清晨和傍晚是最舒服的时段，光线柔和、温度也友好；如果是夏天中午来，最好准备饮水并控制暴晒路段。把它当作一段让身体和视线都缓下来的时间，体验会比纯打卡更好。"
            ]),
            storySections: sections([
                ("适合谁去", "如果你的行程里已经安排了商圈或展馆，世纪公园很适合作为降噪的一站。亲子、晨跑、拍草坪风景，或者只是想在城市里留一段慢时间，这里都很合适。"),
                ("推荐时段", "清晨和傍晚最舒服，光线柔和，人也相对少。中午园区依然能逛，但如果是夏天，建议把大段步行控制在树荫较多的区域。"),
                ("游玩建议", "可以把湖边、草坪和林荫步道作为主线，不必一次走完整个园区。带小朋友的话，建议提前准备好饮水和简餐。")
            ]),
            openHours: "5:00 - 21:00",
            recommendedDuration: "2 - 3 小时",
            address: "中国上海市浦东新区锦绣路 1001 号",
            rating: 4.6,
            latitude: 31.2222,
            longitude: 121.5446,
            tags: ["公园", "湖景", "亲子"],
            tips: ["园区较大，建议穿舒适步行鞋", "周末下午游客较多，适合早到"],
            nearbyTransit: ["地铁2号线世纪公园站（步行约5分钟）", "地铁9号线杨高中路站（步行约12分钟）", "公交世纪公园站：多路公交停靠"]
        ),
        DestinationPlace(
            id: shibuyaSkyID,
            name: "上海中心观光厅",
            city: "上海",
            imageURL: "https://p26-flow-imagex-sign.byteimg.com/labis/fbbbfb4d5158199d632335b7ec4f8eba~tplv-a9rns2rl98-pc_smart_face_crop-v1:512:384.image?lk3s=8e244e95&rcl=202605251825464C211FDC82E8C2CB357C&rrcfp=cee388b0&x-expires=2095064753&x-signature=TK4NgpbC2Z5tlgGkRfAQ6h1M%2FXM%3D",
            galleryImageURLs: gallery("shanghai-tower-view"),
            category: .landmark,
            summary: "俯瞰陆家嘴和黄浦江天际线的高层观景台。",
            detail: longDetail([
                "上海中心观光厅最强的不是单点建筑本身，而是它把整座城市的空间关系一次性摊开给你看。站在高处时，黄浦江、外滩、陆家嘴以及更远处延展开去的楼群，会形成非常清晰的城市层次。第一次来上海的人，在这里通常会迅速建立对这座城市尺度的直观感受，这种高空俯瞰带来的完整视野，是地面步行很难替代的。",
                "如果把它安排在一天后半段，会特别合适。白天先在街区、园林或滨江走动，到傍晚再上来，城市会在短时间内从日景切到灯光状态，观感变化非常明显。晴天的通透感适合看线条和远景，阴天或云层较厚时则更适合看城市灯光和室内氛围，不同天气下其实都能得到完全不一样的画面。",
                "实际体验上建议预留排队、安检和等观景位的时间，高峰时段窗边位置通常需要耐心。拍照时尽量减少玻璃反光干扰，靠近玻璃、避开强背后光或者穿深色衣服都会更容易出片。如果不想太赶，最好把这里单独作为一站，而不是压在多段夜间行程之间。"
            ]),
            storySections: sections([
                ("观景体验", "这里更像是把整座城市摊开在你面前。黄浦江、外滩、陆家嘴高楼会形成非常直接的视觉冲击，第一次来上海的话尤其值得安排一次高层视角。"),
                ("最佳时间", "如果想拍到从白天过渡到夜景的层次，建议卡在日落前四十分钟左右上去。天气越通透，城市轮廓越干净；阴天则更适合拍灯光和室内氛围。"),
                ("实用提醒", "高峰时段人流较集中，观景窗边需要等位。拍照时尽量避开玻璃反光，穿深色衣服或靠近玻璃取景会更容易出片。")
            ]),
            openHours: "9:00 - 22:00",
            recommendedDuration: "1 - 1.5 小时",
            address: "中国上海市浦东新区银城中路 501 号",
            rating: 4.8,
            latitude: 31.2335,
            longitude: 121.5053,
            tags: ["夜景", "观景台", "拍照"],
            tips: ["建议选择晴天或日落时段", "节假日高峰建议提前购票"],
            nearbyTransit: ["地铁2号线陆家嘴站（步行约8分钟）", "地铁14号线陆家嘴站（步行约8分钟）", "公交陆家嘴环路站：多条线路覆盖"]
        ),
        DestinationPlace(
            id: daikanyamaID,
            name: "衡山和集",
            city: "上海",
            imageURL: "https://picsum.photos/seed/hengshan-road-bookstore/320/320",
            galleryImageURLs: gallery("hengshan-road-bookstore"),
            category: .culture,
            summary: "书店、展览与咖啡结合的生活方式空间。",
            detail: longDetail([
                "衡山和集的好，不在于它是不是一个必须冲的热门打卡点，而在于它能够很自然地把旅行节奏放慢。空间里有书、展览、咖啡和停留的余地，你走进来之后不需要立刻做什么，也不用不断转换目标，这种允许人停顿的氛围，本身就是它区别于普通商业空间的地方。",
                "如果前半天已经走了不少户外路线，或者你把武康路、安福路、衡山路排在同一天，这里会很适合作为中场休息点。你可以先在街区里散步看建筑和小店，再把后半段留给书店和咖啡区，坐下来整理照片、翻一会儿书，或者只是发呆休息。这样安排之后，一天的节奏会显得更完整，也不会始终处在赶路状态。",
                "空间体验上建议别只停留在入口层，稍微多走几步会更容易看到陈列、光线和人的停留关系。室内拍照不一定追求大场景，反而是书墙、桌面、临窗座位、楼梯转角这些局部细节更容易呈现气质。若是雨天来，这里几乎是最稳妥也最舒服的一类备选目的地。"
            ]),
            storySections: sections([
                ("空间气质", "衡山和集不是单纯买书的地方，更像一个可以停留、发呆、看展和喝咖啡的复合空间。整体氛围安静克制，适合在快节奏旅行中留一段缓冲。"),
                ("怎么安排", "它很适合和武康路、安福路放在同一条线里。前半段在街区散步，后半段在书店或咖啡区停下来整理照片、休息脚步，节奏会很舒服。"),
                ("拍照提示", "室内拍照更适合抓陈列层次、灯光和人的停留状态，不用追求大场景。店内书墙、楼梯和临窗区域都比较出片。")
            ]),
            openHours: "10:00 - 22:00",
            recommendedDuration: "1.5 小时",
            address: "中国上海市徐汇区衡山路 880 号",
            rating: 4.6,
            latitude: 31.2088,
            longitude: 121.4451,
            tags: ["书店", "咖啡", "生活方式"],
            tips: ["适合雨天备选", "晚间人少更适合慢逛"],
            nearbyTransit: ["地铁1号线徐家汇站（步行约10分钟）", "地铁9号线徐家汇站（步行约12分钟）", "公交衡山路天平路站：步行可达"]
        ),
        DestinationPlace(
            id: tsukijiID,
            name: "城隍庙美食街",
            city: "上海",
            imageURL: "https://picsum.photos/seed/chenghuangmiao-food/320/320",
            galleryImageURLs: gallery("chenghuangmiao-food"),
            category: .food,
            summary: "小吃、老字号和边逛边吃的热闹街区。",
            detail: longDetail([
                "城隍庙美食街最大的特点是选择密度高，而且视觉和气味都非常直接。你走在其中时，很难不被蒸汽、排队人群、招牌、叫号声和各种熟悉或陌生的小吃吸引注意力。对第一次来上海的人来说，这里不是最安静的美食体验，但却是最容易快速建立味觉印象的一站。",
                "它很适合和豫园放在同一天，因为两者步行联系紧密，行程上几乎不需要额外折返。上午先在园林和老城风貌里走一段，中午或傍晚再转来这里补一顿点心、本帮熟食或街头小吃，整体节奏会非常顺。相比列出太多必须吃的清单，更建议先锁定一两家最想试的店，剩余时间留给边走边选，这样会更轻松。",
                "实际体验时要有一点心理预期：高峰时段人流确实大，热门店铺排队波动也明显。如果不想被排队拖住，尽量错开标准饭点，或者把目光放到主街外侧和小巷里的选择上。这里真正值得体验的，不只是某一家网红店，而是整片街区把老字号、游客气氛和城市烟火气压缩在一起的那种热闹感。"
            ]),
            storySections: sections([
                ("吃什么", "这里的吸引力在于选择密度高，适合一次性把汤包、点心、酥饼、熟食和传统小吃都串起来试。对第一次来上海的人来说，这里很适合快速建立味觉印象。"),
                ("怎么逛", "建议先确定一两家最想吃的老字号，再把其余时间留给边走边看。与其一次性排太多长队，不如用更轻松的方式把整条街区慢慢逛完。"),
                ("高峰提醒", "傍晚和节假日人流会明显上升，热门店铺的排队时间波动较大。想把体验做得轻松一点，可以错开标准饭点或优先选择边缘街巷里的店。")
            ]),
            openHours: "10:00 - 22:00",
            recommendedDuration: "1.5 - 2 小时",
            address: "中国上海市黄浦区福佑路 239 号周边",
            rating: 4.5,
            latitude: 31.2278,
            longitude: 121.4920,
            tags: ["小吃", "老字号", "步行街"],
            tips: ["晚间更热闹，适合边走边吃", "热门店铺可错峰用餐"],
            nearbyTransit: ["地铁10号线豫园站（步行约5分钟）", "地铁14号线豫园站（步行约5分钟）", "公交老北门站：多路公交经停"]
        ),
        DestinationPlace(
            id: coffeeID,
            name: "安福路咖啡街",
            city: "上海",
            imageURL: "https://picsum.photos/seed/anfu-road-coffee/320/320",
            galleryImageURLs: gallery("anfu-road-coffee"),
            category: .food,
            summary: "咖啡馆、小店和街区散步体验都很成熟的休闲路线。",
            detail: longDetail([
                "安福路咖啡街并不是那种必须逐个打卡才能成立的地方，它的魅力更多来自整条街持续稳定的步行感。梧桐树、低楼层店铺、门头设计、临街座位和来来往往的人，共同构成了很完整的城市生活氛围。哪怕你没有明确目标，也很容易在这里自然停下、坐下，再重新慢慢往前走。",
                "它特别适合午后安排，不需要很长时间，但最好别留得太仓促。最舒服的方式通常是先找一家顺眼的咖啡馆坐一会儿，再沿着街边小店和路口慢慢散步。你会发现它的乐趣不完全来自咖啡本身，而是来自街区尺度、行人状态和一种不那么紧绷的城市节奏，这也是它很适合和武康路、衡山路放在同一条线里的原因。",
                "如果你喜欢摄影或观察街头气氛，安福路会比单纯的地标更耐逛。门头、窗边、街角、路边停靠的自行车、傍晚开始变暖的光线，这些都很适合拍氛围感画面。周末下午通常最热闹，但也意味着找座和拍空景更难；如果想体验更轻松，工作日下午往往会更舒服。"
            ]),
            storySections: sections([
                ("街区氛围", "安福路最大的魅力不在某一家单独的店，而在整条街持续稳定的步行体验。咖啡馆、小店、梧桐树和低楼层建筑一起，把节奏自然拉慢。"),
                ("推荐玩法", "最适合午后安排一到两小时，不需要列严格清单。先选一家咖啡馆坐一会儿，再沿街散步，看路边橱窗和行人状态，这条路线的乐趣反而来自随意性。"),
                ("适合拍什么", "如果你喜欢生活化的城市摄影，这里比纯地标更容易出片。窗边、门头、路口转角和傍晚的人流都很适合拍氛围感画面。")
            ]),
            openHours: "各店不同",
            recommendedDuration: "1 - 2 小时",
            address: "中国上海市徐汇区安福路周边",
            rating: 4.6,
            latitude: 31.2145,
            longitude: 121.4374,
            tags: ["咖啡", "散步", "下午茶"],
            tips: ["避开周末下午高峰更容易找座位", "适合安排在午后补能"],
            nearbyTransit: ["地铁1号线常熟路站（步行约10分钟）", "地铁7号线常熟路站（步行约10分钟）", "公交安福路武康路站：多路公交可直达"]
        ),
        DestinationPlace(
            id: meijiID,
            name: "龙华寺",
            city: "上海",
            imageURL: "https://picsum.photos/seed/longhua-temple/320/320",
            galleryImageURLs: gallery("longhua-temple"),
            category: .culture,
            summary: "古寺、塔影和城市历史氛围结合得很完整。",
            detail: longDetail([
                "龙华寺的吸引力，在于它让人很容易从城市的日常节奏切换到一种更安静、更内敛的空间感受。和很多需要靠强烈视觉刺激取胜的景点不同，这里真正打动人的，是寺院布局、塔影、屋檐线条和香火氛围共同形成的稳定气质。哪怕你不是专门为了礼佛而来，也能在这里感受到很明确的历史层次和空间秩序。",
                "它尤其适合安排在上午。这个时间段人流相对稳定，光线也更柔和，既适合慢慢走，也更适合观察建筑细节。如果把它与徐汇滨江或附近街区放在同一天，行程会很顺：前半段留给古寺和历史氛围，后半段再转去更开阔、更现代的滨江空间，两种体验会形成很好的对照。",
                "实际游览时不建议太赶，最好给自己留一点停下来看的时间。看看大殿与院落的比例关系，看看塔影和树木如何形成构图，也留意不同角度下建筑层次的变化。拍照时尽量尊重礼佛环境，把重点放在空间、线条和氛围上，会比单纯的人物打卡更有质感。"
            ]),
            storySections: sections([
                ("历史氛围", "龙华寺的吸引力在于它保留了一种很稳定的古寺气质。即使周边城市发展很快，走进寺内后，节奏会明显安静下来，适合留一段不赶路的时间。"),
                ("推荐体验", "如果你对传统建筑或城市历史感兴趣，可以把寺院、塔影和周边街区放在一条线上慢慢看。上午的光线和人流通常都更友好。"),
                ("游览提醒", "寺内步行不算少，建议穿舒适鞋。拍照时尽量尊重礼佛环境，把重点放在建筑比例、屋檐线条和空间关系上，会更耐看。")
            ]),
            openHours: "7:10 - 16:30",
            recommendedDuration: "1 - 1.5 小时",
            address: "中国上海市徐汇区龙华路 2853 号",
            rating: 4.7,
            latitude: 31.1704,
            longitude: 121.4474,
            tags: ["古寺", "历史", "慢走"],
            tips: ["上午更安静，适合慢慢逛", "寺内步行较多，穿舒适鞋"],
            nearbyTransit: ["地铁11号线龙华站（步行约6分钟）", "地铁12号线龙华中路站（步行约12分钟）", "公交龙华寺站：多路公交覆盖"]
        ),
        DestinationPlace(
            id: odaibaID,
            name: "滨江大道",
            city: "上海",
            imageURL: "https://picsum.photos/seed/binjiang-avenue/320/320",
            galleryImageURLs: gallery("binjiang-avenue"),
            category: .nature,
            summary: "适合看江景、看天际线和安排轻松傍晚的滨水区域。",
            detail: longDetail([
                "滨江大道最迷人的地方，在于它几乎不需要复杂安排，就能给人一种“这座城市很大”的直接感受。江面、天际线、步道、栏杆和不断变化的天空，把浦东与对岸同时纳入视线，画面非常开阔。你不一定要做很多事，哪怕只是沿着水边慢慢走一段，也很容易觉得这段时间值得。",
                "这里很适合作为一天后半段的行程，尤其是在已经逛过商圈、园林或展馆之后。到江边以后，身体和视线都会一下子被打开，节奏也会自然放松下来。若是晴天，下午四点以后到落日前这段时间最舒服，光线开始变斜，楼群层次和江边空气感都会慢慢出来；若是夜间，则更适合看霓虹、水面反光和城市灯带。",
                "如果你喜欢拍照，这里既适合拍远景和城市线条，也适合拍剪影与人物。栏杆、步道和远处建筑可以形成很好的透视关系。唯一要注意的是江边风常常比市区更明显，到了傍晚体感会下降一些，所以建议准备一件薄外套，让停留时间可以更从容。"
            ]),
            storySections: sections([
                ("为什么值得去", "滨江大道适合把上海的城市尺度感一次看清。江面、天际线、步道和对岸建筑共同构成很开阔的画面，是那种不需要安排太多内容也会觉得值的地方。"),
                ("最佳时间", "下午四点以后到日落前是最舒服的时间段，阳光开始变斜，风也没有正午那么硬。如果遇到晴天，整条滨江的光影变化会非常明显。"),
                ("适合怎么拍", "这里很适合拍远景、剪影和城市线条，想拍人像的话建议利用江边栏杆、步道和楼群做透视延伸。夜景则更适合拍霓虹与水面反光。")
            ]),
            openHours: "全天",
            recommendedDuration: "2 小时",
            address: "中国上海市浦东新区滨江大道周边",
            rating: 4.6,
            latitude: 31.2396,
            longitude: 121.4997,
            tags: ["江景", "夜景", "散步"],
            tips: ["傍晚更适合拍照", "江边风较大，夜间带件外套更舒服"],
            nearbyTransit: ["地铁2号线陆家嘴站（步行约10分钟）", "地铁14号线浦东南路站（步行约12分钟）", "公交东昌路渡口站：沿线多路公交停靠"]
        ),
        DestinationPlace(
            id: ginzaID,
            name: "静安住宿圈",
            city: "上海",
            imageURL: "https://picsum.photos/seed/jingan-stay/320/320",
            galleryImageURLs: gallery("jingan-stay"),
            category: .stayArea,
            summary: "交通、购物和餐饮都方便，适合第一次到上海。",
            detail: longDetail([
                "静安住宿圈的优势不只是“住得方便”，而是它能显著降低你在整段旅行中的切换成本。很多第一次来上海的人会在景区之间来回折返，但如果住在静安，去南京西路、人民广场、徐汇或浦东主要区域都相对顺，行程不容易被交通打散，整体体验会稳定很多。",
                "这一带也很适合短途旅行者，因为餐饮、商圈、便利店和地铁资源都比较集中。你白天可以放心把路线排得分散一些，晚上回来之后依然有很多吃饭、散步或补给的选择，不需要专门为了生活便利再做额外移动。对预算允许、但又不想把时间浪费在通勤上的人来说，它通常是很平衡的一种住法。",
                "当然，静安也意味着在热门时段价格波动会更明显，尤其是周末、节假日和大型活动期间。预订时更建议优先考虑靠近地铁、但不直接贴主干道的酒店，这样白天出行方便，晚上休息也更安静。如果你的目标是把一次上海轻旅行安排得稳定、省心、少折返，静安会是非常稳妥的起点。"
            ]),
            storySections: sections([
                ("住宿优势", "静安最大的优势是动线稳定。住在这里，去市中心商圈、老城厢、徐汇或浦东都不算折腾，适合第一次来上海、又希望减少通勤消耗的人。"),
                ("适合人群", "如果你更在意便利、餐饮选择和夜间安全感，这一带会比更偏景区的住宿点舒服。预算允许的话，短途停留放在这里通常更省心。"),
                ("预订建议", "热门周末和展会档期价格浮动会比较明显，建议尽量提前锁房。选靠近地铁但不正临主干道的酒店，整体睡眠体验会更稳定。")
            ]),
            openHours: "全天",
            recommendedDuration: "住宿区域",
            address: "中国上海市静安区南京西路周边",
            rating: 4.5,
            latitude: 31.2282,
            longitude: 121.4471,
            tags: ["交通方便", "购物", "短途"],
            tips: ["节假日房价浮动较大", "预算敏感可比较人民广场和徐家汇"],
            nearbyTransit: ["地铁2号线静安寺站（步行约5分钟）", "地铁7号线静安寺站（步行约5分钟）", "公交南京西路站：多路公交全线覆盖"]
        ),
        DestinationPlace(
            id: wukangID,
            name: "武康路历史风貌区",
            city: "上海",
            imageURL: "https://picsum.photos/seed/wukang-road/320/320",
            galleryImageURLs: gallery("wukang-road"),
            category: .culture,
            summary: "老洋房、梧桐街道和小店聚集的经典散步路线。",
            detail: longDetail([
                "武康路历史风貌区最吸引人的地方，在于它不是单一地标，而是一整段连续成立的街区体验。你走在这里时，老洋房、梧桐树、人行道、小店门头和街角转折会不断叠加，形成一种很完整的城市表情。它不会用特别夸张的方式抓住你，但会让人越走越觉得有味道。",
                "这条路线尤其适合午后安排，因为阳光穿过树叶之后，街道层次会变得特别柔和。你不需要严格按地图把每个点位都走完，反而更适合把武康大楼或某个街角当作起点，再顺着兴趣慢慢延展。碰到喜欢的院墙、门牌、窗户或咖啡馆就停下来，这种自由停留的方式，比任务式打卡更能体现这里的魅力。",
                "如果你喜欢城市漫游、建筑观察或街头摄影，武康路通常会成为记忆点很强的一站。它适合朋友、情侣，也适合一个人慢走。真正值得看的不是某栋建筑本身，而是整个街区如何把旧上海生活痕迹和今天的城市节奏并置在一起，这种混合感正是它最耐逛的原因。"
            ]),
            storySections: sections([
                ("街区特点", "武康路的魅力在于建筑和街道状态都很完整。老洋房不是孤立的地标，而是和梧桐树、人行道、转角店铺一起形成连续的城市表情。"),
                ("推荐走法", "可以把武康大楼当作起点，再顺着街区慢慢走，不一定追求完整路线。碰到喜欢的门头、院墙或咖啡馆就停下来，会比严格打卡更有意思。"),
                ("适合谁来", "如果你喜欢城市漫游、建筑细节或街头摄影，这里通常会比传统景区更有记忆点。情侣、朋友、独行都很适合。")
            ]),
            openHours: "全天",
            recommendedDuration: "1.5 - 2 小时",
            address: "中国上海市徐汇区武康路周边",
            rating: 4.7,
            latitude: 31.2082,
            longitude: 121.4376,
            tags: ["老洋房", "散步", "拍照"],
            tips: ["适合工作日下午慢逛", "周末游客较多，建议避开热门时段"],
            nearbyTransit: ["地铁10号线上海图书馆站（步行约8分钟）", "地铁1号线衡山路站（步行约12分钟）", "公交武康路安福路站：步行可达"]
        ),
        
        DestinationPlace(
            id: westBundID,
            name: "西岸滨江步道",
            city: "上海",
            imageURL: "https://picsum.photos/seed/west-bund-shanghai/320/320",
            galleryImageURLs: gallery("west-bund-shanghai"),
            category: .nature,
            summary: "适合慢跑、骑行和看江边落日的舒展步道。",
            detail: longDetail([
                "西岸滨江步道和传统意义上的热门景点不太一样，它不是依靠单一建筑或项目吸引人，而是用非常开阔的空间感让人慢慢进入状态。江边步道、展馆、公园和留白很多的城市界面拼在一起，会让视线和呼吸都放松下来，这种舒展感正是它最迷人的地方。",
                "它很适合被安排在下午到傍晚，尤其是当天已经有过博物馆、街区或寺庙这样的相对密集行程时。来到这里后，行程会像被重新拉开，前半段看展或城市漫游，后半段留给滨江散步和等落日，会形成非常完整的节奏。周边如果再搭配一两个美术馆，整条线也会显得很有层次。",
                "如果你喜欢摄影，这里几乎不需要刻意找机位。大场景、人物剪影、栏杆透视、江面反光和落日天色都很好用；如果只是想散步，它也足够舒服，不会让人产生“非得完成什么”的压力。唯一需要注意的是江边风大，傍晚体感变化明显，准备一件薄外套会让停留体验稳定很多。"
            ]),
            storySections: sections([
                ("路线气质", "西岸和传统景区不一样，它的魅力来自空间感。江边步道、展馆、公园和开阔视野拼在一起，很适合把行程安排得更松一点。"),
                ("推荐搭配", "可以和附近美术馆或龙华一线组合成半天路线。前半段看展或逛街区，后半段留给滨江散步和等落日，节奏会很完整。"),
                ("拍照建议", "这里适合拍大场景、落日和人物剪影。傍晚逆光时很适合拍有空气感的画面，想拍城市线条可以把步道栏杆和江岸做前景。")
            ]),
            openHours: "全天",
            recommendedDuration: "1.5 - 2 小时",
            address: "中国上海市徐汇区龙腾大道周边",
            rating: 4.6,
            latitude: 31.1804,
            longitude: 121.4548,
            tags: ["滨江", "落日", "骑行"],
            tips: ["傍晚风景最好", "江边风大，建议带件薄外套"],
            nearbyTransit: ["地铁11号线云锦路站（步行约10分钟）", "地铁7号线后滩站（步行约15分钟）", "公交龙腾大道龙兰路站：步行可达"]
        )
    ]

    static let trip = Trip(
        id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000000001")!,
        title: "上海 3 日轻旅行",
        destination: "上海",
        dateRange: "6 月 12 日 - 6 月 14 日",
        budgetNote: "舒适型预算，优先减少换乘和绕路",
        days: [
            ItineraryDay(
                id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000000101")!,
                dayNumber: 1,
                title: "老城厢与陆家嘴初印象",
                weather: "晴，18 - 25C",
                stops: [
                    ItineraryStop(placeID: sensojiID, period: .morning, note: "先逛园林和老城步道，节奏放慢一点。"),
                    ItineraryStop(placeID: tsukijiID, period: .afternoon, note: "午后去美食街补能，边走边吃更轻松。"),
                    ItineraryStop(placeID: shibuyaSkyID, period: .evening, note: "天气好就去高层观景台看夜景。")
                ]
            ),
            ItineraryDay(
                id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000000102")!,
                dayNumber: 2,
                title: "公园慢逛与街区书香",
                weather: "多云，19 - 24C",
                stops: [
                    ItineraryStop(placeID: uenoID, period: .morning, note: "上午在大草坪和湖边散步，别排太满。"),
                    ItineraryStop(placeID: daikanyamaID, period: .afternoon, note: "书店和展览空间适合放慢节奏。"),
                    ItineraryStop(placeID: coffeeID, period: .evening, note: "找一家咖啡馆或小店收尾，留些机动时间。")
                ]
            ),
            ItineraryDay(
                id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000000103")!,
                dayNumber: 3,
                title: "古寺、滨江与静安收尾",
                weather: "小雨转晴，17 - 23C",
                stops: [
                    ItineraryStop(placeID: meijiID, period: .morning, note: "雨停后先去古寺，上午氛围更安静。"),
                    ItineraryStop(placeID: odaibaID, period: .afternoon, note: "下午去滨江大道散步看江景。"),
                    ItineraryStop(placeID: ginzaID, period: .evening, note: "最后回到静安，晚餐和住宿都更从容。")
                ]
            )
        ]
    )

    static let packingItems: [PackingItem] = [
        PackingItem(title: "护照 / 身份证件", category: "证件", isPacked: true),
        PackingItem(title: "酒店和门票确认单", category: "证件"),
        PackingItem(title: "充电器和移动电源", category: "电子设备", isPacked: true),
        PackingItem(title: "转换插头", category: "电子设备"),
        PackingItem(title: "舒适步行鞋", category: "衣物"),
        PackingItem(title: "薄外套", category: "衣物"),
        PackingItem(title: "常用药品", category: "健康"),
        PackingItem(title: "雨伞或轻便雨衣", category: "健康")
    ]

    static let journalEntries: [JournalEntry] = [
        JournalEntry(
            date: Date(timeIntervalSinceNow: -86_400),
            title: "第一眼上海",
            placeName: "豫园",
            moodSymbol: "晴",
            content: "从豫园一路走到老城厢，游客不少，但节奏没有想象中急。上海的第一天比预期更好逛。"
        ),
        JournalEntry(
            date: Date(timeIntervalSinceNow: -36_000),
            title: "老城小吃很有意思",
            placeName: "城隍庙美食街",
            moodSymbol: "饱",
            content: "边走边吃很适合这种轻旅行，几家老字号排队比想象中快，下次可以把附近咖啡馆也一起收藏。"
        )
    ]

    static let transportTickets: [TransportTicket] = [
        TransportTicket(id: UUID(), type: .flight, number: "MU5101", provider: "东方航空", origin: "上海", destination: "北京", departureDate: ticketDate(month: 6, day: 12), departureTime: "08:10", arrivalTime: "10:25", duration: "2小时15分", price: 980, seatInfo: "经济舱", remainingCount: 9),
        TransportTicket(id: UUID(), type: .flight, number: "CA1852", provider: "中国国航", origin: "上海", destination: "北京", departureDate: ticketDate(month: 6, day: 12), departureTime: "13:40", arrivalTime: "15:55", duration: "2小时15分", price: 1160, seatInfo: "经济舱", remainingCount: 5),
        TransportTicket(id: UUID(), type: .flight, number: "HO1257", provider: "吉祥航空", origin: "上海", destination: "广州", departureDate: ticketDate(month: 6, day: 13), departureTime: "09:20", arrivalTime: "11:55", duration: "2小时35分", price: 860, seatInfo: "经济舱", remainingCount: 12),
        TransportTicket(id: UUID(), type: .flight, number: "CZ3531", provider: "南方航空", origin: "上海", destination: "深圳", departureDate: ticketDate(month: 6, day: 13), departureTime: "18:05", arrivalTime: "20:35", duration: "2小时30分", price: 920, seatInfo: "经济舱", remainingCount: 7),
        TransportTicket(id: UUID(), type: .train, number: "G2", provider: "中国铁路", origin: "上海", destination: "北京", departureDate: ticketDate(month: 6, day: 12), departureTime: "07:00", arrivalTime: "11:30", duration: "4小时30分", price: 662, seatInfo: "二等座", remainingCount: 23),
        TransportTicket(id: UUID(), type: .train, number: "G12", provider: "中国铁路", origin: "上海", destination: "北京", departureDate: ticketDate(month: 6, day: 12), departureTime: "15:00", arrivalTime: "19:28", duration: "4小时28分", price: 662, seatInfo: "二等座", remainingCount: 14),
        TransportTicket(id: UUID(), type: .train, number: "G7385", provider: "中国铁路", origin: "上海", destination: "杭州", departureDate: ticketDate(month: 6, day: 13), departureTime: "10:18", arrivalTime: "11:05", duration: "47分", price: 73, seatInfo: "二等座", remainingCount: 31),
        TransportTicket(id: UUID(), type: .train, number: "G99", provider: "中国铁路", origin: "上海", destination: "香港西九龙", departureDate: ticketDate(month: 6, day: 14), departureTime: "14:00", arrivalTime: "21:31", duration: "7小时31分", price: 894, seatInfo: "二等座", remainingCount: 8)
    ]

    static let themeRoutes: [TripThemeRoute] = [
        TripThemeRoute(
            id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000001001")!,
            name: "亲子乐游",
            tagline: "博物馆、海边与古迹，老少皆宜",
            systemImage: "figure.2.and.child.holdinghands",
            tint: Color(red: 0.14, green: 0.52, blue: 0.33),
            placeIDs: [uenoID, odaibaID, sensojiID]
        ),
        TripThemeRoute(
            id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000001002")!,
            name: "情侣慢游",
            tagline: "夜景、书店与海边，适合两人同行",
            systemImage: "heart.fill",
            tint: Color(red: 0.78, green: 0.29, blue: 0.17),
            placeIDs: [shibuyaSkyID, daikanyamaID, odaibaID]
        ),
        TripThemeRoute(
            id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000001003")!,
            name: "美食探访",
            tagline: "海鲜市场、精品咖啡与街头小吃",
            systemImage: "fork.knife",
            tint: Color(red: 0.76, green: 0.47, blue: 0.08),
            placeIDs: [tsukijiID, coffeeID, daikanyamaID]
        ),
        TripThemeRoute(
            id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000001004")!,
            name: "都市徒步",
            tagline: "森林参道、公园绿地与海滨步道",
            systemImage: "figure.hiking",
            tint: Color(red: 0.08, green: 0.45, blue: 0.54),
            placeIDs: [meijiID, uenoID, odaibaID]
        ),
        TripThemeRoute(
            id: UUID(uuidString: "E40C6B91-5A7A-4E00-B456-000000001005")!,
            name: "摄影打卡",
            tagline: "古寺晨光、夜景天台与海边余晖",
            systemImage: "camera.fill",
            tint: Color(red: 0.43, green: 0.34, blue: 0.72),
            placeIDs: [sensojiID, shibuyaSkyID, odaibaID]
        )
    ]
}
