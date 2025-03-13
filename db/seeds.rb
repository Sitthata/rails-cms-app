# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb
# This file contains real-world sample data for seeding your CMS database

# Clear existing data to avoid duplication
puts "Clearing existing data..."
News.destroy_all
Post.destroy_all
Video.destroy_all
puts "Existing data cleared."

# Create News articles
puts "Creating news articles with polymorphic content..."
news_articles = [
  {
    title: "Climate Change Summit Concludes with New Global Commitments",
    body: "The International Climate Summit concluded yesterday with 137 nations signing a landmark agreement to reduce carbon emissions by 45% by 2035. The agreement, which builds upon the Paris Climate Accord, introduces stricter regulations for industrial sectors and establishes a $100 billion annual fund to support developing nations in their transition to renewable energy sources.\n\nUnited Nations Secretary-General António Guterres called the agreement \"a crucial step forward\" but emphasized that \"implementation must begin immediately if we are to avoid the most catastrophic effects of climate change.\" The agreement will take effect in January 2026 after ratification by at least 100 signatory countries.",
    reference: "United Nations Climate Change Conference"
  },
  {
    title: "Major Breakthrough in Alzheimer's Research Announced",
    body: "Scientists at the National Institute of Neurological Health have identified a new biomarker that could lead to earlier detection of Alzheimer's disease. The research, published today in the Journal of Neuroscience, indicates that changes in certain plasma proteins can be detected up to 15 years before cognitive symptoms appear.\n\n\"This discovery has the potential to revolutionize how we diagnose and treat Alzheimer's,\" said Dr. Elena Vasquez, lead researcher on the study. \"Early detection means we can potentially intervene before significant neurological damage occurs.\"\n\nThe research team is now developing a blood test based on these findings, which could be available for clinical trials within two years.",
    reference: "Journal of Neuroscience, Vol. 43, Issue 12"
  },
  {
    title: "Global Semiconductor Shortage Expected to Ease by Q3",
    body: "Industry analysts project that the worldwide semiconductor shortage, which has affected everything from automotive production to consumer electronics, will begin to ease by the third quarter of this year. This improvement comes as new production capacity comes online and supply chain disruptions related to the pandemic continue to resolve.\n\nTSMC, the world's largest semiconductor manufacturer, announced completion of its new Arizona fabrication plant three months ahead of schedule, adding significant capacity to global chip production. Meanwhile, Samsung and Intel have both reported increased output from their existing facilities.\n\n\"We're seeing light at the end of the tunnel,\" said Maria Chen, senior technology analyst at Morgan Stanley. \"While certain specialized chips may still face constraints, the general supply situation should improve significantly by September.\"",
    reference: "Semiconductor Industry Association Quarterly Report"
  },
  {
    title: "UNESCO Adds Traditional Cooking Methods to Cultural Heritage List",
    body: "The United Nations Educational, Scientific and Cultural Organization (UNESCO) has added traditional cooking methods from five countries to its Intangible Cultural Heritage list. The additions include traditional bread-making in Morocco, kimchi preparation in Korea, pasta-making in Italy, curry spice blending in India, and ceviche preparation techniques in Peru.\n\n\"Food is not just sustenance, but a vital expression of cultural identity,\" said UNESCO Director-General Audrey Azoulay. \"These traditional culinary practices represent knowledge handed down through generations and deserve recognition and protection.\"\n\nThe designation aims to safeguard these cultural practices and promote their continuation through educational programs and cultural exchanges.",
    reference: "UNESCO Cultural Heritage Committee"
  },
  {
    title: "New Research Shows Benefits of Four-Day Work Week",
    body: "A comprehensive three-year study involving over 200 companies across multiple industries has found that implementing a four-day work week led to increased productivity, reduced employee burnout, and improved job satisfaction. The research, conducted by the Work-Life Balance Institute, showed that companies maintaining the same salary while reducing work hours by 20% saw an average productivity increase of 8%.\n\n\"The data challenges our traditional notions about work schedules,\" said Dr. James Peterson, who led the study. \"Most participating companies have decided to permanently adopt the shorter work week after seeing the benefits.\"\n\nEmployee retention rates among participating companies improved by an average of 27%, while absenteeism decreased by 31%. The study also noted improvements in employee mental health and work-life balance metrics.",
    reference: "Work-Life Balance Institute Annual Report"
  }
]

news_articles.each do |article|
  news = News.create!(
    reference: article[:reference],
  )

  news.create_content!(
    title: article[:title],
    body: article[:body]
  )
end
