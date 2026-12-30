Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648279;
	b=nWKw96Iqq15WRqCriqOaZ44s2UgmBBot/PRFMcBob+Q0OfnxDlg0hO4BageMiu4tAm5y
	 yvBZYHXiJpgolY1xqPprE3tUGFZTlUfjeOdTQxmODWyQeIX/trCbqgg7kov8oTYYV6SPH
	 xb4yIAr0vexJxXApESzmsI52gQDrhw2lDz/BGGF/6xsoJmw5flzqUtSjF2pNomoORsJ3f
	 O3hr2FJTvB065ap3y15/7RzywN1l9owkMqp6Xzye0NNnn9P6KzK2aArJZ9vOym4TBu3Cl
	 N+oRICYnTeNeHpy9vcIFhQsJbII0uYGEHTxyeukIg+yKqzQ7yfQ4ATN0lKhr+r5smJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
	b=dlXk0gn+o2h6ZWMrspz0biUWoQxVwGoJ97i39ckIANCJZ+WPHQfHCLKGA+yDAkfSL7vF
	 FEz+wR/LmWeV8uFsWxl4GzzXfXMrpHha2IunK6ZGYEM7AoS70KhqwikZ3cPJTAl43yQKH
	 4gwV7fo+tx+HQaFi5GbYhR84BAVXvfcVlV63nMTT2uHaZv0wmuoFdeX7yis/8dLgZ04ru
	 0k5cwR6gEACkIac0ymBm1our5e5jZxn7OhjPRShoJGTdAATI3LycGvMLYer29hVmXb/gj
	 JiRVRG/nvVhN4QTQMWNIRi0i9dzTho1LGQ06PCAkH3HNhQDK7pNlBhMwF7zWtG6NkAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRA9QJ9A;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0308E606A684
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 16:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0308E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRA9QJ9A
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so6153565a12.3
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 08:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798648278; x=1799253078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
        b=aRA9QJ9AB9kkdljtle2om7yh/238RX3RtONKs0XA/1lrGlwcL+S0FcYs6neu7oZNjk
         V0o/VxCGlVurNtJOFumSLf07+usLLtI6jJZ3kYCqZwf9NSW5S4q2gxFJKTp5u6PSwWy3
         U9+esBkbR5eErZcXNDBoZNDCkSMh7DLAX8EWmOpkQmrJ8CDEh/O3+w4lupyCGGyM13/a
         0AnAbWUY9zKDT4xPohiqhyNBEbl8TQGPj8Bo5D6THwb9brZdiWmq5/hHIURSfH1EPLPg
         Y6kAOEJvaBpsQ0nWFn+VurImK1oXLR/VEgS4s7ZHunMtbYrtNKxqKUqcZdoLvqU8Lcfd
         RgSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648278; x=1799253078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xxIgpiJxb7pvXlkCfX7JeS1W/+IKjJOD7S7QLs+rWaM=;
        b=LdwYsB8GL/3eveoE4mDnEJILf3/teyu8dtL51CYwCMdn3A6wdjuVPaL8hvMMbEo65I
         felr6Hf/2WCNKaxDgtSdvgdMKJKbhrM2GanwU9abhfz7i1e7RP5DxmEPD0Tlh/7y1A81
         KBuCWJSXKwwyJqewJRgzBB30BAwPKFDComoNH2EaVuiMlRiBDDLyWmlvOni4D8JotE2J
         XbAQPYhwcVqrKIA0f7fmBJ4JM28vuz9k33prf8YOmOig+qJdYYE/4+SbPPDh5uYSDQbQ
         WgVX6MSKbBWv6LBS0E3yfF11yCZzCIi+ZoLH23j9vx+GGSGELSpmuw+zkZMNVwhoYBVY
         L8xg==
X-Forwarded-Encrypted: i=1; AL+hErFA0ghLa320dTDLN6bvaitSZhtUnd8AqTcmUSLBmPTLnzmkr71Hxxe2Q6qneN+84YQil2LN5+6AvsQMHzYSRxWEh1LAyik=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmfSpvkx97EdWe96HxseN/TeUaLi/PfO7eVi8eqPtKfse3grix
	vx2QU5j9z2J1mjnKXHJAy0RZOTPFtAObK2xeL8tRnuMXVDBmE9ukJ0z9
X-Gm-Gg: AZFdTZc20Uu+HV6fSjDsoS1+ZGNKMAb2fhn+vW9QbD8uORiZzjSGc/VCHHdeFo2c3gY
	jg5sK5qbByK5+U2lVQ3VE/xqmDXg5+TxNYksVntGQatHFE0MzRR019UsSwXVVVnbdbu6N01OD+6
	VCDoDvIv04Oc44C2AxZABZcrHW67NKFHJfLPvy0qyY1DAfaU16F/ZI1rYd2j4GTylNErcxOSwnv
	xZT0kIaxxyfOrIFYgjd47QG6MCbZKt6mvdE+BNo0m+kCXnuW8pv5q+cLljuziRYAsd020d/qvMo
	YQ7YNru0Wy6DE7++OpeD5chlT1mX5eGCGPBvzm62HAE4i81q0Xz+ZWonaFkHUKN0bKcwFhDkLiK
	citxbrtTqpgNXLG6jLQtH4feqnUDZJ5z+MEZrCTJhuSf4o0gY1ehprqtLUBf5ErA9nTJ0oEVCr0
	G25odZ/OeX6di1kJl4EK+v87wuS7pj60ZBGmOwhzunhbhS9zvjc08CsksVmaZXA8pgrTO7dhEvk
	QvLPYuFtURIKmT667wutTlbrDj7rfXktFB+k5FTZ832x17IbNbcLr6bNzU5mimy8fI/AwYwRX0/
	07FjZwggg1cR/CkO0S8C+jPoGA58QM7TyU+7OUL/roFi6AJTubj6lYo1ynILQpwubSEkfDPCf7a
	qZxvkrIm52wTl18sUDit0GGiwVPv1dwSQ3Zd6z4NLYsMoiC0QX4HeVE6Mn8ah1a/DN9GHJAVr2B
	hrysI=
X-Received: by 2002:a05:6a20:2586:b0:42e:1cc0:452b with SMTP id adf61e73a8af0-430dd41b2c3mr25147857637.33.1798648278094;
        Wed, 30 Dec 2026 08:31:18 -0800 (PST)
Received: from localhost.itotolink.net ([42.117.110.163])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm7590768a12.28.2026.12.30.08.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:31:17 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	jarkko@kernel.org
Cc: paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/2] KEYS: limit the work done by nested keyring searches
Date: Wed, 30 Dec 2026 23:31:00 +0700
Message-ID: <20261230163102.1899-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A search through nested keyrings has no limit on the total work, so an
unprivileged user can keep a CPU busy in the kernel for tens of seconds
with a single system call. Patch 1 adds a limit to the search. Patch 2
stops /proc/keys, which searches once per key, from holding
key_serial_lock during the searches.

Tested in a VM on top of ec4bfec84a86, also with KASAN, PROVE_LOCKING and
PROVE_RCU. Finding a key six keyrings deep and in the last of 150 sibling
keyrings, searching for a missing key and refusing a cycle work as before.
/proc/keys gives the same output for different read sizes and for pread(),
and was read while other tasks created, revoked and invalidated keys.
Unregistering a key type during a read was only checked by reading the
code.

An AI assistant was used to find the problem and to write the patches, the
descriptions and the tests. A reproducer is available to the maintainers
on request.

v2 -> v3:
 - Patch 1: no change.
 - Patch 2: rewritten. Drop key_serial_lock during the searches instead of
   sharing one limit between them. The shared limit could hide possessed
   keys and made the output depend on the read size and on the keys of
   other users.
 - Patch 2: corrected the Fixes tag.

v1 -> v2:
 - Rewrote the commit message.
 - Also count revoked keyrings, keyrings without search permission and
   the keys checked by an iterative search.
 - Share the limit between all keyrings searched by one call.
 - Do not hide -ELOOP behind -EAGAIN from another keyring.
 - New patch 2 for /proc/keys.

v2: https://lore.kernel.org/20261230131743.1916-1-ihopenre@gmail.com
v1: https://lore.kernel.org/20261229164916.46379-1-ihopenre@gmail.com

Lee Seong Hyeon (2):
  KEYS: limit the number of links a nested keyring search looks at
  KEYS: do not hold key_serial_lock while listing /proc/keys

 security/keys/internal.h     |  2 +
 security/keys/keyring.c      | 15 +++++++
 security/keys/proc.c         | 77 ++++++++++++++----------------------
 security/keys/process_keys.c |  6 +++
 4 files changed, 53 insertions(+), 47 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

