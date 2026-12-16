Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417914;
	b=ZjW55wCNW47Xtin7/RMSs7m3VsEjk1pAcYE6KfXCWTPsEmiJOy0RSLdGWEHhVHxpBsKD
	 Dy87XqZEyjehKeueN7N89FS6fdhNROCumLDcTjYmAPbIqXO9e9UkP5II+Op99uf8r5Gov
	 fq4ZeQ+ZsYeU33YB58tEsX7ZDcBCmjCK6IZL77jIEFgeYEGNAL6KgyT1dROctELTaVgRn
	 8HrHcDime60bYNj4yvs1E4u3JLMuNw9VJ9u/8K9ahNnf138XEyn+ngJflKAIgIy2KTiYN
	 QrWukNQlHoaOMBt94k9VbWaLxAVOZGZi3eZ42CbWxZpi6lEHwmwXs7/KhW+OlIJ6pxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=hW2REcXDJOtD+X2zbl54E/H6VRiE+zDybC7ruQAUvEU=;
	b=txN5SiCubeC3CVlnofavLRsal/BvCx/BzZ+VPYUNb4Je3V3Qhh/R5M3Z8dOb4pq6kJ41
	 heYritF9h6ChAJwlRrN9Kk5xsaFRpAGfL9SUdedDCeToNDbcao5didmXkYn5CV3/CP50V
	 acyuGr772H1W0IgRVaA1S+5d2o6jVRInDVPdzmneWWPo7QhnW6CJ1eQkKFevuUzXC/tpJ
	 vwjYwMXrkr0/c/0gNuPlj9RASUdvQHjKvlY0lwudNv46fCVhs6rkQSimQpwU5plSD6BSg
	 ABfSJAk9nCWlJjkjl0H9To/CGtlJrcF5849uz/+XTAzIsXOqrOb5Zly1fSw8D/+Bu4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=BL1gtANy;
	arc=none smtp.remote-ip=84.16.66.169
Received: from smtp-42a9.mail.infomaniak.ch (smtp-42a9.mail.infomaniak.ch [84.16.66.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D88E606A322
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 10:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D88E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=BL1gtANy
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jq9Y10Jgnz17X9;
	Wed, 16 Dec 2026 11:45:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797417908;
	bh=hW2REcXDJOtD+X2zbl54E/H6VRiE+zDybC7ruQAUvEU=;
	h=From:To:Cc:Subject:Date:From;
	b=BL1gtANyzbs5MLdGCgziFUbVTvJ/BbcQ3f55YmJyIhaMnZmDDIhaskixU6UBb+3Z+
	 hJGYzr8UTvLKxiXxH7kCaULp1IcxUC3a5gBZWe5S6xh32vUrrzcG+hPzDWQ2G8TeZJ
	 ctta34wlzNBYgm+ezAyT5cPmeOE2tH2I7ApG3oTs=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jq9Xy2YQmzD9j;
	Wed, 16 Dec 2026 11:45:06 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Bryam Vargas <hexlabsecurity@proton.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jann Horn <jannh@google.com>,
	Jens Axboe <axboe@kernel.dk>,
	Jonathan Corbet <corbet@lwn.net>,
	Justin Suess <utilityemal77@gmail.com>,
	Kees Cook <kees@kernel.org>,
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>,
	Leon Romanovsky <leon@kernel.org>,
	Matthieu Buffet <matthieu@buffet.re>,
	Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>,
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>,
	Paul Moore <paul@paul-moore.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tingmao Wang <m@maowtm.org>,
	Ubisectech Sirius <bugreport@ubisectech.com>,
	Willy Tarreau <w@1wt.eu>,
	landlock@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH v4 0/2] landlock: Document the threat model
Date: Wed, 16 Dec 2026 11:44:53 +0100
Message-ID: <20261216104457.377718-1-mic@digikod.net>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Infomaniak-Routing: alpha

Hi,

This series documents how Landlock applies policy to the credentials
used for an operation.

Patch 1 follows up on Günther Noack's io_uring documentation [1] with
guidance for sandbox authors on delegation.  Patch 2 helps reporters
distinguish policy bypasses from compatibility bugs and limitations.

[1] https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com

Changes since v3:
https://patch.msgid.link/20261207202349.2805999-1-mic@digikod.net
- Clarify the ring-sharing warning and warn about thread-only
  enforcement in the ruleset setup example (patch 1).
- Explain layer checks in terms of attempted operations and clarify
  how to classify a report or request missing coverage (patch 2).

Changes since v2:
https://patch.msgid.link/20261207171850.2666336-1-mic@digikod.net
- Clarify what authority sharing an io_uring ring can delegate through
  registered personalities and SQPOLL setup credentials (patch 1).

Changes since v1:
https://patch.msgid.link/20260707210336.2060040-1-mic@digikod.net
- Classify the documented operation under the applicable domain, not
  just its effect. Loss of inherited restrictions does not require an
  explicit domain transition (pointed out by Günther Noack).
- Distinguish intentional TSYNC policy replacement from unexpected
  loss, and clarify that userspace chooses best-effort fallback.
- Shorten the model, drop the sandbox-construction guidance and avoid
  repeating limitations (feedback from Jann Horn and Günther Noack).
- Add patch 1 to explain io_uring delegation in the userspace guide.

Regards,

Mickaël Salaün (2):
  landlock: Document the risks of sharing io_uring rings
  landlock: Document the access-control threat model

 Documentation/security/landlock.rst      | 104 ++++++++++++++++++++++-
 Documentation/userspace-api/landlock.rst |  47 ++++++++--
 2 files changed, 142 insertions(+), 9 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

