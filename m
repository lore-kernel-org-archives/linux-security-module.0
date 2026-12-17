Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527495;
	b=uqUL0vvK0JX6lvlK33bqw/l9M1ERy12ladVOk8rOv3IjoeKxmZFIqqcPP4XmythiHkFg
	 GS6zCKtTHf7N18nxEutscFUKjtCpEqHa+dF1AItM53wXl9nV4gY41UQnHXpGWHCsDTWSD
	 kHuMkLbkNuLuEPqHDC8zWooeeVkVT72JgngxwHxnBKr2OgIhOUNgX4HChjEVAPGT609Rf
	 qQVQY1ks+q7uDusHaNKzf8RZsStE3wBFZ4fQkc4LL6Hhrz188oD8zsZCLw3aEVN5UqkSl
	 AT7E0SFLdWPYpYvWnrA+lsGWOM45pk+ihutNmrB60jFUfFkMXbgF+ZQ4NVPnZKXQofg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
	b=tA4MIA9QSol00uuy3VW7jGAVzGeHd++6MLX81mCQUvVJtuk1tsv9GrhBYNSp5vdJoGaA
	 K0+1k6Z73JjBOHZPA27ix9ebtaWRNVB01w5mqx1dJr+g8RergcXkjqTpINCMcaIVvGVVY
	 GjqaEeck2UcPJT9CZU7CqDiMXqZp7fSCboGs9GO3Bxkv+bHLOP3XIp6QeQqTKQRdpYOW9
	 fjfJRbuI4TaVeNQW+fx9cRFA0Tjsq9VNOxpX/jmxvl2ZDWiQYLJ392xewPTt3Wzg7kzcW
	 xPCP0LkpCX/qCiHhfvJ0kz2tryd35t5DfPevCKEiMjSWZETaq12ZlTpgIekAbUCUOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzO9XxMU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE8260A2613
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE8260A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzO9XxMU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a32576da88so617092f8f.3
        for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 09:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527494; x=1798132294; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
        b=AzO9XxMULVmxCELJjudpZVJbqrXfUvyn+ryHbsM06ns0DqphAwg2ueFY+k6XDkGMA6
         Ksc/d4j0MXC1+LiCDVreLm4WfyUlAhO07H29rYzc+amhcVsGH9xDT7IY1nR6XBbuDCsE
         pSi818csxxaUUt36wNZJkiXDDRj9m1tMzkSrfjebTQ4v0Nvf2EWWaJzAheJSuY6RdLQT
         2DqIaidKOKOY0bvuAi1sh9QInvcBGBCYZwX4uy6p2XYvdI54E2YoFHD+EHRaFggHABCF
         kn0vS/5cO0arsdN9Gtmizr0MZvUYwnpDfgN7BWMWTbwiq+nS1XWtqGdaqcelB/Ibxnnt
         ZhgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527494; x=1798132294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mc8UPkjLsBUiYHBA/PZygEnmq8GIX2lodqIrHxaE8os=;
        b=jhIfQmUXCb4zyCc2BMgWG28wd5XE5ms9XHuXhkizIS68M0lXvNdlQvUBAYCOtMFTuo
         Hm8tA601cviBv4Z6jXGv2VedLi8hz3YC1n6htb+AvSq6KCsOj7tElLzIT9gJefd5E/+7
         aJlPN+nwrpO0DROaCyzWtvQ+tREntIkCdOKm1T0PokPa7TyZHowhClSntlsZ1KPI+8Cv
         60VY42QyJxVzFx2btMDmoWjUQI8YgpSS10NuIQYOrGUQTNp2wOgJHkLzKThcAXLoQyMj
         E8DbsAK+cKCBpymOKDdpa+JDMmBA3TUv3lEYkLq1xO9V1b/tgpjddq4FdkY1UNSBDKgO
         JQYA==
X-Gm-Message-State: AB4q+uGFtK7f0mAVhYEBUxNyW+YqcSypqdnNWHZE6DzA/xYf+BvzF+xX
	l1Fiv6kpamons4IunRCviE2C1v7fSgv03Le6k5e1HfPBDm9BwyGBFjS6
X-Gm-Gg: AZFdTZenoVCMsLYbwNbL7uIQ14aumWep/DERMVO1UQgy0XKJvD8piMHH+cIu/6drNrA
	00I0qECilOBenlD3MV6mTjKdRBuNziSiWF827O15gGE97/Dc1PY0LPE/suPeoF7Qt3+8U6KOSwu
	mR84qlKt4PyP/pgnQnLd5zCLoy7nEbWBZ1n6uTVCMm6kLPz/NVpD5QPvAfLlO+TWDRZAEi/gRhg
	ReynyKeqK1jh532vtyTFrDot+UcNRVcE5rWbxoVLAaw6EhseXXZ0syqFQ3LNdHe5AjVPZZUJCnP
	i6yqsqEmLGO1jlQADSTBHQCz1DB5aNQsa1Scq7M7gouxYayl9p4ZRheBE13OaWOD8DETNhH8xmu
	7wrWlFdj7oWjClzUm+9hYcOoDg6YCZqh2l38OkWq1VQSLqDofUEZjSf0egYlP79oq5ZxvM2Ulim
	b/ve+34zm2ud02Fjco1yV7TN52UvvOGqIzeJlIZlRdHft6ttmoMK1COWs0pjFZxxhgukKZTFHSh
	5ovMTLXX7/nUCA2kxPswyyKolVyGpyE0uam8CRXP7YuRtfXyfig3yLBnUMkR2bNFPEqEdqWDk38
	5mUyqIt4+JgpjtvVjGRCf2wgHU8cZsqm2cuBSFqQNgN4TxjkQeHwaC9cEGqF/amdOeaOcsPSrIw
	=
X-Received: by 2002:a05:6000:2383:b0:4a7:b365:19df with SMTP id ffacd0b85a97d-4ec1d5ab538mr4401974f8f.35.1797527493838;
        Thu, 17 Dec 2026 09:11:33 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14083598f8f.33.2026.12.17.09.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:33 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:56 +0100
Subject: [PATCH v3 06/27] selftests/landlock: Fix the reported clock tick
 rate in fs_bench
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
Message-Id: <20261217-selftests-refactor-v3-6-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

Since time is measured using times(2), ticks per second are obtained
using sysconf(_SC_CLK_TCK) instead of CLOCKS_PER_SEC.  (c.f. times(2)
man page)

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/fs_bench.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/testing/selftests/landlock/fs_bench.c b/tools/testing/selftests/landlock/fs_bench.c
index 78d1efcb2d20..05082562d272 100644
--- a/tools/testing/selftests/landlock/fs_bench.c
+++ b/tools/testing/selftests/landlock/fs_bench.c
@@ -32,7 +32,6 @@
 #include <sys/prctl.h>
 #include <sys/stat.h>
 #include <sys/times.h>
-#include <time.h>
 #include <unistd.h>
 
 #include "wrappers.h"
@@ -206,7 +205,7 @@ int main(int argc, char *argv[])
 	       end_time.tms_stime - start_time.tms_stime);
 	printf("User  : %ld clocks\n",
 	       end_time.tms_utime - start_time.tms_utime);
-	printf("Clocks per second: %ld\n", CLOCKS_PER_SEC);
+	printf("Clocks per second: %ld\n", sysconf(_SC_CLK_TCK));
 
 	close(curr);
 

-- 
2.56.1

