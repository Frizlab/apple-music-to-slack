import Foundation



struct Conf : Decodable {
	
	var slackToken: String?
	var slackTokens: [String]?
	
	/** All of the configured tokens, whether they come from `slack_token`, `slack_tokens`, or both. */
	var allSlackTokens: [String] {
		(slackToken.map{ [$0] } ?? []) + (slackTokens ?? [])
	}
	
	enum CodingKeys : String, CodingKey {
		case slackToken = "slack_token"
		case slackTokens = "slack_tokens"
	}
	
}
