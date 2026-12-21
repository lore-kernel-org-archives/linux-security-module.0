Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797863127;
	b=hyzsSFpEwdVvTnqzv8uEPoDE1gv9e1oEYbs2rQutwPvj6KBgNv6nKpkwvL1Pg2NJYGqj
	 YWuAWn9XY5vIRike4uvSHp+rFrNJhe+Dl9lWJS31vU4BUX6Jwr3aFhcf5EuICrO4dsunx
	 fD0yp+Z1u1BJbgwC4pube6xOupHuSmjbj93ojAkCVB95J0QNMsXT8XLJg+4H/6zjsHCso
	 hgKVHjkV1lxn7uWrkEr6c0LQ3huui/Bejz6k7f+43w6ak/W+tT0eECN8vI/XDq32Iw03L
	 7wHNjfK3sG7nO20372dI6O9WOOrDetefnMirY16D7AH1lpkQxzk5WlTHmyB+cz1UrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863127;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=aUlgQODuW1xLfy+3OmPjqS6nsBht2LvKWyrh/y9HrC0=;
	b=0uvXDjci9QtZudhTtBm28jMsHmQ8nJRYI/PJLFwTvQS+5An15d7SlzIq7KHJcXCHYdDV
	 7YXF+/jGz7wRq9nmA/tvH6qG8F6AasmQVO8S/T/ZoGnRW9jJ7t7OYlQPi0dARqRD/aRTN
	 6LCk4cqoxRzCLyfDXhVOTlmSMmtQZhwiC5hSj5a6/Nqdy5UGJZjKtaA+zLlgsJYqsieRF
	 SXm2KN5SmCSleWDFnklj+SPmYfB4F/Xuqpp5gFnLGMICjdRae2C0aTImqgDJu/XrTfCap
	 Xg0/w/0BYGPwEyNcaEHip8lQkBlTwERbW++r6RU1X14e+OO0YI+5A9gIVqY/GG7+62w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcvC3cxQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570A2606A31A;
	Mon, 21 Dec 2026 14:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcvC3cxQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E431F000D9;
	Mon, 21 Dec 2026 14:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797863126;
	bh=aUlgQODuW1xLfy+3OmPjqS6nsBht2LvKWyrh/y9HrC0=;
	h=Date:From:To:Cc:Subject;
	b=IcvC3cxQSUjW19knG/yAksg+bk/NmvfNAZ6SoqDnZycK9P6QM4WScrkGLBKNd4YkH
	 oWJVxgh18FF1pe4qx3xrBjz4+TiUesiYKftAMHuGH5dA2Wzv3Qn0VXX0hZbY0jH0RE
	 Jik0QyGAHAjDHDDF8CrFE1Tze3iyVW5RrXjb/l7q0VY9KPMY6QuKBtcQaAM6zngYjw
	 yIoTffO2GRB8XF8X1II1Ux3AXOG8CtP5tP7powIyCymWwl9XAfAFfwFGbhnF/NlH7H
	 L1o7q9+QZgtXA9jLue5jknCg57I4Cv18lsO0b6u+O5IkHK8nk/Aw0LptHT0pqYO+6H
	 ArRoXX0n4UBWQ==
Date: Mon, 21 Dec 2026 08:25:24 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: torvalds@linux-foundation.org, linux-security-module@vger.kernel.org
Cc: Adriano Cordova <adrianox@gmail.com>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] capabilities update for 7.4
Message-ID: <ayk21LZ2Lenq8no8@shallyn-amd>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sergeh/linux.git tags/caps-pr-2026-12-18

for you to fetch changes up to df025989bfdeca11c2e3368795bf0b3b6d6126ff:

  security: commoncap: drop stale CAP_FS_MASK FIXME (2026-11-09 08:28:44 -0600)

----------------------------------------------------------------
Capabilities update for 7.4

This branch contains just one trivial patch:

	security: commoncap: drop stale CAP_FS_MASK FIXME

removing a stale FIXME comment.

----------------------------------------------------------------
Adriano Cordova (1):
      security: commoncap: drop stale CAP_FS_MASK FIXME

 security/commoncap.c | 3 ---
 1 file changed, 3 deletions(-)
