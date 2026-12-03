Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.16.66.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325770;
	b=U4gt/Uq1O5ogEe+F2KI5HcwzzksG9DL86em6SfAg8ydP/Stxu7wkYb4P5CMsDrgFfAcb
	 xf5JEmBms+VXCo5E9BGN9cb+LBQW42PaXRbMyJeMLqsfgB3psCdGqnCwzMD/pZTe/FVxD
	 pBK+78dzqjo4rAZWMjdbS2QW5SIkKW/OkXCWijJ9bYiZgw2yWcd6XmWpzqK74FYDsiEqz
	 qFUPUHYnknaP9lfCgv6H7316o8CPX2sahF4XU/kRAffJkkybvIGqEHpbP8YRRRMSnT10P
	 IQYRYCP8wQ3WU4q4hB93HCBlCReW5YzwWXWL7MpX1D5DIrq5w1O1dJBI9jtABioX2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Infomaniak-Routing;
	bh=UyO89WKC1Qd7pc0brh8+qzLbcSHiQHj1wy0L4TM3CEw=;
	b=e6Rqjqg8v+QkD0MN3ueHfSAA9LkkQgJ/inmMws6WN9rio3zcgMg3Kd1VH15H62Zr8awK
	 xh3ud0ESNWC19AvZAeh6tAE3evF9nA0UYxYTUc0r7VwCZwbXS9PtLS6ilxE8au5dq2nQa
	 WPcAHxA75gO2P+lGwj/de3q8ZjHpinpbdlWzq4p/D95HrhMwCt/NZcop32ofT3bTrNk3k
	 1I60ZSsN0JWHs2RZxCnhvxxBZ0ttKRtjrRL6CjJi9xKJYCGmJmA/ZzDSs1rf1O5eBaSNo
	 inkIPkRJfHoc0FiRdlfctojQOmIss5RmG0PrkCEyIfF+x1gRUfXVqBVz7KMRdCkSQkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=yjE36+cu;
	arc=none smtp.remote-ip=84.16.66.168
Received: from smtp-42a8.mail.infomaniak.ch (smtp-42a8.mail.infomaniak.ch [84.16.66.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B1A606A688
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 19:22:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B1A606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=yjE36+cu
Received: from smtp-3-0001.mail.infomaniak.ch (unknown [IPv6:2001:1600:4:17::246c])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jgPf62D5bz9SQ;
	Thu,  3 Dec 2026 20:22:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796325758;
	bh=UyO89WKC1Qd7pc0brh8+qzLbcSHiQHj1wy0L4TM3CEw=;
	h=From:To:Cc:Subject:Date:From;
	b=yjE36+cuI6W8u9UOSusY7TqArvqPQQ5coOe2yjoAK+EC3rxxuEEVZsGEMBeTeUFHX
	 ciG/IfG3TWfn4I45EsMbj+Hn65RH5Du9PWV5ADfz62BMwBIWzD20h/+omOJKIxs7R4
	 3gPgMdv9I9x70/Wl2vB9rlQnBrUhc20QVfAJsknY=
Received: from unknown by smtp-3-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jgPf52PL9z658;
	Thu,  3 Dec 2026 20:22:37 +0100 (CET)
From: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Oleg Nesterov <oleg@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [GIT PULL] Landlock fixes for v7.4-rc6
Date: Thu,  3 Dec 2026 20:22:23 +0100
Message-ID: <20261203192223.1259240-1-mic@digikod.net>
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

This fixes a Landlock issue where TSYNC could hold exec_update_lock
indefinitely while waiting for sibling threads.  A per-process flag now
serializes TSYNC calls instead.

Please pull these changes for v7.4-rc6 .  This commit merges cleanly
with your master branch.  Kernel changes have been tested in the latest
linux-next releases.

Test coverage for security/landlock is 91.9% of 2911 lines according to
LLVM 23, and it was 91.8% of 2894 lines before this PR.

Regards,
 Mickaël

--
The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mic/linux.git tags/landlock-7.4-rc6

for you to fetch changes up to e39d4badb631f2b1fe6dafd4e988cd2da81a6b9b:

  landlock: Do not hold exec_update_lock across the TSYNC wait (2026-11-30 15:39:10 +0100)

----------------------------------------------------------------
Landlock fixes for v7.4-rc6

----------------------------------------------------------------
Mickaël Salaün (1):
      landlock: Do not hold exec_update_lock across the TSYNC wait

 include/linux/sched/signal.h |   1 +
 security/landlock/tsync.c    | 140 +++++++++++++++++++++++++++++++++++++++----
 2 files changed, 128 insertions(+), 13 deletions(-)
