import Book.Chapters.Intent
import Book.Chapters.Help
import Book.Chapters.Appearance
import Book.Chapters.Plans
import Book.Chapters.Skill
import Book.Chapters.Quote
import Book.Chapters.RaisePay
import Book.Chapters.Budget
import Book.Chapters.Venue
import Book.Chapters.Talk
import Book.Chapters.Profile
import Book.Chapters.Invite
import Book.Chapters.Listen
import Book.Chapters.Flirt
import Book.Chapters.Bill
import Book.Chapters.Kiss
import Book.Chapters.FollowUp
import Book.Chapters.Rejection
import Book.Chapters.MatchGoals
import Book.Chapters.Repair

namespace Book

def rule : Topic → Rule
  | .intent => intentRule
  | .help => helpRule
  | .appearance => appearanceRule
  | .plans => plansRule
  | .skill => skillRule
  | .quote => quoteRule
  | .raisePay => raisePayRule
  | .budget => budgetRule
  | .venue => venueRule
  | .talk => talkRule
  | .profile => profileRule
  | .invite => inviteRule
  | .listen => listenRule
  | .flirt => flirtRule
  | .bill => billRule
  | .kiss => kissRule
  | .followUp => followUpRule
  | .rejection => rejectionRule
  | .matchGoals => matchGoalsRule
  | .repair => repairRule

def evaluate (t : Topic) (s : Situation) := (rule t).run s

def recommend (t : Topic) (s : Situation) := (rule t).advice (evaluate t s)

def selfRespect : Part := ⟨"Какой ты, когда никого не надо впечатлять?", [
  intentChapter, helpChapter, appearanceChapter, plansChapter]⟩

def earning : Part := ⟨"Как зарабатывать больше и жить по средствам", [
  skillChapter, quoteChapter, raisePayChapter, budgetChapter]⟩

def meeting : Part := ⟨"От первого слова до приглашения", [
  venueChapter, talkChapter, profileChapter, inviteChapter]⟩

def dating : Part := ⟨"Свидание, на котором вас двое", [
  listenChapter, flirtChapter, billChapter, kissChapter]⟩

def afterDate : Part := ⟨"Что будет после", [
  followUpChapter, rejectionChapter, matchGoalsChapter, repairChapter]⟩

def book : Outline := {
  title := "Как быть мужиком?"
  subtitle := "Как зарабатывать, знакомиться с женщинами и строить отношения"
  prologue := "«Ну что, у тебя с ней получилось?» Так друзья встречают тебя после свидания. Подробности можно оставить при себе. А что тебе самому хочется понять? Мне с ней интересно? Я дал ей понять, что она мне нравится? Она тоже хочет продолжения?\n\nУспех в знакомствах здесь означает умение проявить симпатию, распознать взаимность и выбрать отношения, в которых хорошо обоим. Отдельная часть посвящена заработку. На примере первого заказа разберём, как найти заказчика и что можно позволить себе на полученные деньги. В каждой главе ты разберёшь знакомую ситуацию и попробуешь применить один навык на практике."
  parts := [selfRespect, earning, meeting, dating, afterDate]
  epilogue := "После свидания друзья снова спрашивают, как всё прошло. «Я чуть не пропустил последний трамвай. Так хорошо было, что забыл про время». Ты уже предложил встретиться снова. А сейчас пора на футбол с друзьями.\n\nВернись к своим ответам из первой главы. Выбери одно дело на ближайшую неделю, которое зависит только от тебя. Например, предложи встречу, если хочешь увидеться снова."
  appendices := [
    ("Переписка с развилками", "Придумай три варианта одного диалога. Начни с первого сообщения и дойди до приглашения. В первом варианте она соглашается, во втором предлагает другое время, в третьем отказывается. Как ты ответишь в каждом случае?"),
    ("Пять минут после свидания", "Запиши ответы на четыре вопроса. Что мне понравилось? Что меня смутило? В чём проявлялся интерес каждого? Хочу ли я встретиться снова и что скажу об этом?"),
    ("Практика на четыре недели", "Первая неделя — свои планы и внешний вид. Вторая — пример работы на вымышленных данных и расчёт цены. Третья — новые разговоры и приглашения. Четвёртая — разбор опыта и честный разговор о желаниях.")
  ]
}

def Outline.chapters (b : Outline) : List Chapter :=
  b.parts.flatMap Part.chapters

def allTopics : List Topic :=
  [.intent, .help, .appearance, .plans, .skill, .quote, .raisePay, .budget, .venue, .talk, .profile, .invite, .listen, .flirt, .bill, .kiss, .followUp, .rejection, .matchGoals, .repair]

theorem allTopics_complete (t : Topic) : t ∈ allTopics := by
  cases t <;> decide

theorem coverage : book.chapters.map Chapter.topic = allTopics ∧ allTopics.Nodup := by
  native_decide

theorem chapterCount : book.chapters.length = 20 := by native_decide

theorem completeOutline :
    book.parts.length = 5 ∧
    book.parts.all (fun p => p.chapters.length == 4) = true ∧
    book.chapters.all (fun c =>
      !c.title.isEmpty && !c.scene.isEmpty && c.topics.length == 3 &&
      c.topics.all (fun t => !t.isEmpty) && !c.exercise.isEmpty) = true := by
  native_decide

end Book
