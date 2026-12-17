Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527518;
	b=Smb1Hptbwao6gcWRKowVL8OD9YcVv/j6n9lFD0tI9rmqrRLDEGsVKmTMIRxMWW/T2/fN
	 awbFM9GKe/+bbIb3tiNukOyICTUXTyxxwByKkc/2nu3XsZE0F5ir8j/PEwEJcUIHA6Ylf
	 p62SCWV5JvSeBec8nDf3Rc96dJqQK+IH5Opa0x3htKIs24dozt75c+FoD5DsjTObBw5BZ
	 M42c41uAKkFl4MzGqWui7LDTUSQt0labeo1/FsdeeNrYfwib9ooFLKQ4LQuVpqkl8XBWJ
	 V6fuIfBgCQJkC9xgHGMvJD30Vfkk0Qu6RY2T9cjTI2gqHn3zf/klu+pOlhS8Hn1TqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
	b=ifFcHn/7a27XwrCBf/l1nK4tSXjE7iFQSIKz9TPx/YD4VHetzkREw9DbNwQ6hpLKtM2h
	 4LvMkJGGYV/n4z3gOkp/BuEj1Eh+gTUBtpVhRcvvDXx+TcNLmLeJQsrr+kIjxWUez2mUk
	 jnvrAjUbx054bjy3a2zmSa+XJu4CxKuEBptXecNLVsMqvCx+cprmpS2hR8KorzInVtVjP
	 8Ukz0P47Ktu7sJ1JJis+5P7Af5YQyoIsv64xoBD4XBIMfeqqRw0tIN1cawXAQieCKd+Up
	 ljJsVNIuZw9F5Mom/6KC10VPy2Bz/0oMXZkdwC5L2N8R6oiHbOelgzOYfOqJ2n5GVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FK/h/k3g";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78123606B4D8
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78123606B4D8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FK/h/k3g
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso923813f8f.1
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527517; x=1798132317; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
        b=FK/h/k3g14D7Q1o1JnYNhKH8ZT42pYWvhwsVLcPNlmeKheROo1FIqRz9QXvdzvlNwL
         23ucLbPKz6P/iM8evb4QVG0usNLeJU2pAvWLlv9uAAfeDaM+PTdDGGoGP3zNrsJOj8/q
         we3vl2x2HndEzxSS4EYtyPQ9EplpKRF0J4zHkB8ve247CK23HXioBsdYOiNcfyPkACqV
         zZXiPx68ECvgFlftUF2ZaTBfYk+GrdrjobDiJlSjeFZWC9tY2pBgV23BtW3P0GyknxmE
         ratmr7XpH2YYDR/G8S0tzcTWal3zVV1vWFXNwC2S4EtpbisF1J6iODIEYVG1i4e3mh2q
         /auA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527517; x=1798132317;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wx7i9kAEZRNEobUwLz/Q+1CO7FYIhUHCnlHV5k5oT3I=;
        b=Csvr38X0EyE1H0DSp61dFJbUpnDj7yuMZ7w21bvxNdilclu2QjreOV4fLumnDzhi74
         AdROtqgpkux/fIrqWfaPOt2e/hyHhL0cBsYHb1mtBAeLGGtDpBfxcRJTex7BWMutWWWY
         3o0fwJq4IK6R/FJ2XUeMN27ssnfM9BqvmXX/rZzgfSA+pSx1lT7FI6W+Uxrxoa5+H3Z6
         GGsn+Px8gAk1uXfjvAdOSnr29vifksQGONmdGvJdpJ4h302JiFQVipY9RwusJI6dbgiq
         WgOwyZv0gH3a/rsJph2Ph5YS+oaA90V+ie5DGnv70Ls+VFYnFSHWRCeHfQ6Ykr/lnN5Z
         kH5w==
X-Gm-Message-State: AB4q+uGCBpC7mFOF6YJ6E9/qanTzXuXF34llc9uEBZW3oRAz115MSI4J
	og8JdcPKmC9oC0zu4sJszlu5u2RCHXjsxzMDHMcjZWthRpYLMCU6jjnN
X-Gm-Gg: AZFdTZfOqbXwJS6YM87SfBszMU3+7m5z4iXzjT+HKrV8Y9oBuEuAWl7JxKG17ZDJMSM
	6cPPhNhnjTn7aLDER5TSRSeUBS3IYiFhfmsjt2Hx4rUjwp7sB1LYo1498mULqqXkSpnuq/4MM/c
	6VC+DGAUv1+fw/tnAsD7FWOXkGnpoHJvqR2qpw1t+lv8yIbQH4UHGfLImGBzV9/+S678853Dqz1
	66dOueZnqVNL9OXJ74mi0YGgEP7gntVZv168l09mzOBM9iUdJn89VE5dXdI5aMHN9I2FZuKWbs2
	WvBw++4WXHLgqlOhOorZ4n2s5N6m8W2fB4DqMxnvnA/6WGe36XhMsWsRQj/LS7VHZtPbIM9ec8f
	KdjqMKfPwcIxqJeHVn4+8kXGDcHtbAFM+yrX72Ft2V12u001FhhAwUq+VWyMFwD1n557762+ffS
	F1K1j0ORHs9Mh23pJZmXwOWxZdWE82M9kroUR3DIKbsO+iiMEP5vc7LQzbBPRiRrgxtjRqJFNeB
	a+d+5EClzjMwFsd+INUS3LZAjarl6x1gFZWvSj9C3GoxFc3zVwh0RehrqG8cqZa1Dorpq2B84YP
	vG3YXzRal/HOyHqOH6brD7HFc3Yse+pujnTJRRB1n4XRixkSgR/LeTu7rmYCqepM9vtlLpsfSGs
	=
X-Received: by 2002:a05:6000:260f:b0:4eb:76c1:6857 with SMTP id ffacd0b85a97d-4eb852d63b4mr8379909f8f.23.1797527516992;
        Thu, 17 Dec 2026 09:11:56 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm15469485f8f.4.2026.12.17.09.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:56 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:09 +0100
Subject: [PATCH v3 19/27] selftests/landlock: Fix off-by-one in
 regex_escape()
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
Message-Id: <20261217-selftests-refactor-v3-19-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

The final check in regex_escape() was off by one byte
and should require one byte less to put the NUL byte.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/common.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/selftests/landlock/common.h
index d96c1e2604df..c52bce357afb 100644
--- a/tools/testing/selftests/landlock/common.h
+++ b/tools/testing/selftests/landlock/common.h
@@ -309,7 +309,7 @@ static __maybe_unused ssize_t regex_escape(const char *const src, char *dst,
 			*d++ = *s;
 		}
 	}
-	if (d >= dst + dst_size - 1)
+	if (d >= dst + dst_size)
 		goto err_nomem;
 
 	*d = '\0';

-- 
2.56.1

