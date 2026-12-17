Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527499;
	b=z+Jv0P/E03Ijru1vHvvlgVqJrcvZqaEC5ofzp5GR+d5Sd7Dl2OSk2Q1ExlQUGSV+wjwT
	 6aw93PqSLMWtTyd49QPOWmLghm7fwMoOmXPT77VhovgHLNK5TuIaJNIf+WxUXA2JgsEPJ
	 NkVUJwL/uYLwkmGf92Fh7V3Ip8EfPnWMbA1Mi9IwsARldxV9S9Gd+BXjspP52Dzbj8gOS
	 wm6j6j1sHhDG69VXfHrZmT7H2Spphwt5xs3JvqqOC2GtP1jYeAM/wE9OzE5z6O/klcMf2
	 lrKOz7Gj6XirmBVvQZRC6FtGYHMO/cyw4zZ3uNXGfdR+UGfwi83nTIM1Ah7nJ6ZVZIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=r+BsOqRys5LVPJlz2tO4PgsFEz674R5ziGGHaL6RSgs=;
	b=Ja6teUWtSLxJNvvP0Vdg45ipPVXPpFeJtogR7nQ04eQoQuMvyUGMFgCajx1d3RDCuv9Y
	 Dpf2drfTzKA+wpH9ODAEWK+d+jMgU6brPpkQILLJhEopMQbBuCrbp29nI6t9DW3a6J/nM
	 tgiq4PDd9tJMB0hfRhOsdSCk9HRx8CVmILV3wMXS/Vd6IPzML4jCcWEiyhpQdZBlbk5wQ
	 73Ze8H51uvBobgLUCdwTailNeK8oz0kjbJMQONP5hkFDdAa3QuS8zuLAKL1fuLOt3Z6Sx
	 ta1ONUr4w90U4SdC/qD1FQjdxlkHMSYjpSSixuqEfIs1j3lzkQm3/05Lovu8n5UDyBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxXwDBTe;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75A860A2614
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75A860A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxXwDBTe
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so672647f8f.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527497; x=1798132297; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+BsOqRys5LVPJlz2tO4PgsFEz674R5ziGGHaL6RSgs=;
        b=FxXwDBTeLFA0GewqK/ct4jWjEUV7S1j/2mHmbxHAUTDHln7Fr71mL9d8M2Q7oTZ+bG
         B4KypsPB+08f4OmHZsYkILZygZbbzmIpGaYBhKt+HpaUCa0eMV0noAdUEFgPBEj6FOTa
         BLDTiVsWdCscCh9HRInoOUz4Da+cRr+7gc6dOwode9ScvN/0dp7zgmUFowUUxqVQncuS
         idLk0TQJAdJK+b/WZNgI65GPNp3JlVWVySC+oDA6cOGD2t98IAv/H2ayAiIIE2fF5WVs
         R5PhdY1zUufY3eVyZg3mxLe4vPi7mRUCyMU+PCrqqVR0Bm/8/zysa6U+GC1nl6oukMOD
         NJUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527497; x=1798132297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+BsOqRys5LVPJlz2tO4PgsFEz674R5ziGGHaL6RSgs=;
        b=mxn7fk7VFIlhVnPjNsxQzDlFvnXbva+Cq7ryt+BJFcZwe+Qt0SGuk4qf1dBhBTzzL1
         s0bTMhQcaBEWqh0MorRCrCNv19Hp6xKzvHd5igpk3kiE2hvO3tUFgPauXxWA5bPoNPx8
         PRXH+vj2/Z2X9rg0OwmVyOVB5ue7dfNCKy1p5GqPUNSxEgN8JTaiXfSjblPq8sjb4+Fk
         B1jFStDniLGWc8n3DWxrQX0BZR0ccZVMic5bFFfuiD+EI1lW9FoAL2zBvlQTsQ7TQ+jG
         z73b3SRvbtVjMggIgoZID7IKrfK87aFeGutALLoW4XF5oDZIEAQPPhRLtPH1ZtVffxPk
         9Piw==
X-Gm-Message-State: AB4q+uGTaukiVqtNtTPvVr5NkgSQObXfspb4cy6P7Y08kHktgAvloIls
	FM4WC3semRuhQbIdj7AEGlyb8lRTQ4pliadB1S0e4rSpCkjIOdyM7Wky
X-Gm-Gg: AZFdTZeFgUpdpMn4CEL16ZU3c/FRMXiW2OStQsay1iD/V7Um1M6z9kyk1aSEAQDC1ji
	VHkWiZbSP/fQweIyeHBUX/1Q5nG6KuaRY15J7K1bIZMCJZpzRJsowFfjknaDIIq02jMSc4MLUgh
	Xv61eMwmKuxURA+DPPfF7jweEV/qel5sgpDq4VW36Jg+/J4Z9rePf3DTtv3RKKgmXZYK8khgzFC
	CbmvvV8yg87LklT3sTFAv84MMwmjrF/nuvOp8g6LrTPMik/6XuK5pQpzhxccXDWc19zRhA6Yn/k
	uCTlpRxTDmbjqO2MYnGNXiMTLP6z9iJED/g7bXa08uzm4DB6pXV6LxDFFQC9vzdR1iYKLCCzEzh
	X5kjt1hKM23NNvDLxdWrfBZ94mBahu4624+18HQlMT8u2SilLqWJIqBIQfYwLkHs4LgDdW6ikiY
	WB15yIF41WTPyUCSujZNQcse2ZR128pZv0toifjemLsK9Gdwa7D65AEpYn6uIM3HqUvixz23sMu
	zjxFqCWDNHt4MntRjtAx02CeFcybE0IUd97z465kvfoFKNB85YXKnprjx9BZvJzE7SZT5BQ1T6g
	T0TZIIlrxPkjnX1A8fg9rQlhjQQornscvneB1fFarUox3b/9ZiaNXM57wg5vLCAiPj8sg/KxEFM
	=
X-Received: by 2002:a05:6000:2990:10b0:492:a72:9303 with SMTP id ffacd0b85a97d-4ec1cdfa41cmr3729010f8f.22.1797527497251;
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm3280160f8f.6.2026.12.17.09.11.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:37 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:58 +0100
Subject: [PATCH v3 08/27] selftests/landlock: Handle a missing control
 message in recv_fd()
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-8-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

CMSG_FIRSTHDR() returns NULL when recvmsg(2) did not receive any
ancillary data, e.g. when the peer closed the socket without sending an
FD.  recv_fd() dereferences the result unconditionally and crashes
instead of returning an error.

Return -EIO in that case.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index a6fdfb422fad..28375d0383d5 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -173,7 +173,7 @@ static int __maybe_unused recv_fd(int usock)
 		return -errno;
 
 	cmsg = CMSG_FIRSTHDR(&msg);
-	if (cmsg->cmsg_len != CMSG_LEN(sizeof(fd_rx)))
+	if (!cmsg || cmsg->cmsg_len != CMSG_LEN(sizeof(fd_rx)))
 		return -EIO;
 
 	memcpy(&fd_rx, CMSG_DATA(cmsg), sizeof(fd_rx));

-- 
2.56.1

