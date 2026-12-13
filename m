Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126553;
	b=FCwZmS0Xwd2gZb0EUcxc6QORltNNqeGfqEEGNGKd88cakJLiwA+7ZYdKkq86GX1QBK4l
	 2uR08CimOSq8uOqAzCPLCMdUmnibSIMef7Opy5LpC41Z9sxSpkT4SbRq8g0ogcA/eIHQG
	 Yr0pzs/ZsJPv+IWxZ7bCJgO0Zeh5lT3T8gsgTrHu1aXjKF9bKk6T8CBO84NOOB3Nou+RW
	 hp2maTg4znOUiqf+H9s+bmRSNgewBsutQhSZbzE2T+XbL8nvIHzFUucviWiJ+R9mAH02x
	 F8INvD1sp6ndSq1wMP+kEtvCkECMHHHnCZfWp4PNLuJpT5XBioZqTODC55GcqM8RPqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
	b=GSpV9WPv8tMfTUaZHuqOHP9Fp8DUg5GR22dPVJKCkBuIaRYzT6QrP8Oq7lsue9OJGN3m
	 YuRxMaD+YWlJY0Ez26ACnRkRjg+QpedycBPZx+oVH64S96Vv1NBqd7zGhFkbTqo5toZiL
	 WBQkaKOClf4OmGsiqNyNNsWpaE9TB5Tf+551/N3a6z6yW/9m3+3Bmrxvt8v5NPK9YrODr
	 eeSXv3+6xMM0xxV7cI/ao0RHA+5ipupfoxtzaQw1AExnCndd9ISAOSd0ux15xj4pdwe2y
	 +Zy39MAMha+Vi3SiC0vHx4KyIM5+CLE+Pt21kDBNt7XLPRVE2/Jy9kTSlSAVtRaBiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NV/58sLi";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3055606A325
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 01:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3055606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NV/58sLi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-389b2887035so2317208eec.1
        for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 17:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797126552; x=1797731352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
        b=NV/58sLixbBoRM6wddXUJ6k8UigQbuvi+xqcKiCFM7osazesXD/o7kOPQZO1pTrFZi
         32+xZBlQkuy71FKuZDGC3529WwMiMSmd8hFEiOf+2jVO+6ZNFppt69Z5AlyoImFj6VbH
         rOtE9R7hZKnmT/uNZ1s/oR+o5HeLX+9VvtBY1KaI9BTLfM671yhxLSyY+5GmDXc6n+D+
         +2pdRTIroaM78v/0C+j7SAT7sD9WB+YlSqE2OsBcOPzNVkn3PXv0Pt4WOSx+h6EneJQc
         AIagMN1Cr/UDHQVEibhv7IxTexFweY9OUhg5rGGOpu+tWh5o2dKxfG15fRBgdT65jIzo
         5yPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126552; x=1797731352;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vifg+QaksFcXcz6N6T5W0ifGyr2dPOrdE6gm0MxNktc=;
        b=1ZLLNbmugbm/QkGev0Rozb+1jDhg64jI9m35ti0GjHyEBz9ODsosAb19Lobnqq2hJ0
         tDkG8AE0b6comvUT1HMESgHxAV+Wn5w170iNPtrYyIEtfGhW4LiwNUfiv5s4nEDWSod1
         8ThjIlk5yoSRWrscZqoWWIJLEJx1q0Yv7qrHRrUqv2E7xb8yQgOHtxcqnFYzGwp5NGFX
         3F0ndX9CPdBusQqejWnJQ/mLC1Jv+uAxrjPhdfgXmxufn/VMIi5QZ3x+pG/NXQ2xAwfj
         LN53Vq4g8byYWlrsVo3s1rUDdgemo17vfelmM+MEzSN3+ES/j1BNwePLyOCBqaO1DYmW
         eSPA==
X-Forwarded-Encrypted: i=1; AL+hErHj8Hb+ZzyyYdh46Gw40ssIT7IGOBJDieW7tgExmMwaNAuqVEV2SQbsBaE6CGqfE/JYCj6tMKyMu35tkapMDofISI8Ja7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEq2bthFwgA1rZeJ5VLYDk5z6GOzXyu96gN3Ogl4FzrEImtDUT
	TBHWZ3RqQAKxhB1UE14/l+PQEE6W1EsTgp1QjgK234KdeZkCfuX0gEul
X-Gm-Gg: AZFdTZdsjvdgfr1SmAdkAs3fj/Uuem1m01ySDizR2acOb7pElH8oI/rvDZhJ+UDXTjn
	KTM6+uVCpf4S3sTWtS8h7FrahvLsHgc1tK9Vvn2Xc7bQPMtLSPfptUXWqr/qnROGkJ0hrXJiQnP
	/6Z7qrLtPJdj4eGZqxEx4lp+kQz/JR08hqX8iAQmZ9sQXig235vmBH9RhqfY6sLidEKH942VjZV
	GFH4QZAgY3HBSZpsx50JWw7AOIRnFBg43Pk7/dbF7OxrNgzCWo1GJOpMNfJcZbMbNOaJH8H+7jm
	GPZCOe1/A93mMUukP6kmABT9QI/lrU2/dRV8xaPk4CET5CckYekMSUtAEeeji8LBHA3QI2aqY0X
	PWZrffchEZqyt5kGXzpFXBQkuwDhXNBWiF9DF0Zx4QQfY0qWTET5n5L0YrcOdLSafFAX2XB4lfk
	0WJLcRnGNrEf7XgH+OYM+SFy1mWVz7TCzNbPYMBL2BumJFnxqybVDWdO/iQuaNW3V5nVxKWL/z5
	ZWkd5yl/+RqGWKzG3tZtjZl1TizZiA3OJu9SwczagQjS1ygqXLOKOuD2igM47ivHyxYtHPAVGxv
	a1e8cSExaiwWGYq+BJaOdjESZ8ceZHvL0MnRsavpY/tF/zSXewJPsVgNWWTAuchFShyuyTWb8PB
	QFHAsDkSCbu3aQT38isgVnwU=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr2589361eec.31.1797126551670;
        Sat, 12 Dec 2026 17:49:11 -0800 (PST)
Received: from DELL.taile6251f.ts.net ([61.39.199.202])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7288d1csm13270784eec.1.2026.12.12.17.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:49:11 -0800 (PST)
From: Beomseok Kim <dilddream31@gmail.com>
To: mic@digikod.net,
	edumazet@kernel.org
Cc: Beomseok Kim <dilddream31@gmail.com>,
	Matthieu Buffet <matthieu@buffet.re>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v1 0/2] landlock: Fix UDP autobind check/use race
Date: Sun, 13 Dec 2026 10:48:08 +0900
Message-ID: <20261213014811.637568-1-dilddream31@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This is the Landlock UDP autobind check/use race fix I previously sent to
security@; as agreed there, I'm posting it on the list.

Landlock predicts a UDP socket's implicit bind(0) from its socket_sendmsg
and socket_connect hooks by reading inet_num, but that prediction is not
atomic with the autobind: a task sharing the socket can clear an unpinned
local port with connect(AF_UNSPEC) between the check and the bind, so the
send path then autobinds a fresh ephemeral port with no Landlock check.
inet_splice_eof() autobinds without going through socket_sendmsg at all.

Patch 1 adds a socket_autobind LSM hook, called from inet_autobind() under
the socket lock immediately before ->get_port(), and moves Landlock's
check there: it is then atomic with the bind and covers every autobind
path (sendmsg, connect to a remote peer, and splice) in one place.
inet_autobind()'s callers propagate the hook's error (e.g. -EACCES).
Patch 2 adds a regression test that fails without patch 1.

One point I'd leave to your judgement: inet_splice_eof() returns void (as
does the whole ->splice_eof chain), so on the splice path a denied
autobind is still enforced -- the port is never bound -- but the error
cannot be surfaced to userspace.  Returning it would mean turning that
chain into an int return, which seemed out of scope for this fix.

Based on mainline commit c7e6e95444f8.  Built and tested locally; the
selftest passes with the patch applied.

Beomseok Kim (2):
  landlock: Add socket_autobind LSM hook to fix UDP autobind race
  selftests/landlock: Add UDP autobind race regression test

 include/linux/lsm_hook_defs.h               |   1 +
 include/linux/security.h                    |   6 +
 net/ipv4/af_inet.c                          |  38 +++-
 security/landlock/net.c                     |  62 +++----
 security/security.c                         |  15 ++
 tools/testing/selftests/landlock/net_test.c | 195 ++++++++++++++++++++
 6 files changed, 268 insertions(+), 49 deletions(-)

Cc: Matthieu Buffet <matthieu@buffet.re>
Cc: Günther Noack <gnoack@google.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: Serge E. Hallyn <serge@hallyn.com>
Cc: David S. Miller <davem@davemloft.net>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org
-- 
2.56.1

