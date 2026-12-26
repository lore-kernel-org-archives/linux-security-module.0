Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252344;
	b=Vk6vtADmpbkJ5mfGBA7wzlc0PXB/0fSMQsR0BL7inE+eECD2QfRLYdOi9+H63kk/aI4r
	 cMuvQuCRGp62MXGZXRH757FDyV+VujYsfZmCnf+bI3eQRpVivc3LP50YlTWCyn4BVTRdy
	 m1TtOziUo5O9pycXyaP58WmqjwLVxHJb2X1O/DytiNNUnMd6axkyOFzgD51vXz9Di2ab2
	 6u4zsb6i4R8bMrshtyGIRGtnz3RmDfppuCtBJTQcTdxMGGfmiLMPKOGF/KVEhFisVr7Uk
	 Z0RmCx3AZONvLycs+SN8BBSsg7C8N6rVCrZmKfAjYYvMAdDnWfQ71VhzHF0VJqDJliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252344;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=23Z9IzLXRG8OPqbf7QeiWvozS+qF7OJt3g4i2EDTTqw=;
	b=BrS7CnrOSwbSUk0fMl1rrVfL41leAvp5f5lKJpA5Z1O08SO5Kv9TFYXL9UwZPBqIZ+b7
	 I3miJY2nqef07ud0QxQwq+KlzimbXWTSQn8SyQ1/EO8XN6LCbgnYM3lRpJucSoFTJo6Vd
	 TlFo5zCSXT8+8CF2z7GYSyB9tRlG3XdFc53YfU9Ukf0qVXTB0YYHmAWGt72fAutF50bnb
	 JLEJb1z9H+xy5qtwfdJPyt/ioSTFzNc03AurNFjk/JM8z4eaVBbOCYrGWSgxgfXjxy+OQ
	 wMKaA7CJiRQt4nfHwGzJQ30FSOBerugGkwdoNorwtwCjOWUcNVeYzsME4m8E9hQy0Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1367606A329;
	Sat, 26 Dec 2026 02:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1367606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 8e0664ac00d411f29a56ed5b684f684d-20261226
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM, HR_SJ_PHRASE
	HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT, HR_TO_DOMAIN_COUNT
	HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_LOWREP, SRC_LOWREP
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:d81cc212-c5ce-4423-b5fc-0c62aca2caa3,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:d81cc212-c5ce-4423-b5fc-0c62aca2caa3,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:ae95d378a70b652c02c5861b35d9f344,BulkI
	D:261226103216AN6SLG4Z,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 8e0664ac00d411f29a56ed5b684f684d-20261226
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(36.106.123.253)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 613987077; Sat, 26 Dec 2026 10:32:11 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
Cc: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E . Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guicai Ma <maguicai@kylinos.cn>
Subject: Re: [PATCH] apparmor: fix use-after-free in find_attach() after the xattr check
Date: Fri, 25 Dec 2026 21:32:09 -0500
Message-ID: <20261226023209.117129-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225193307.970107-1-malhyuk97@gmail.com>
References: <20261225193307.970107-1-malhyuk97@gmail.com>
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

On Sat, Dec 26, 2026 at 04:33:07 +0900, JongHyuk Kim(MalHyuk) wrote:
>  - ns_rmdir_op() removes a namespace and all its profiles without
>    changing ns->revision.

This also applies to sub-namespaces: destroy_ns() removes them via
__ns_list_release(&ns->sub_ns) without bumping their revisions,
including on the namespace-removal path of aa_remove_profiles() (which
bumps only the removed namespace, not its children).

> @@ -448,8 +475,9 @@ restart:
>  					ret = aa_xattrs_match(path, profile,
>  							      state);
>  					rcu_read_lock();
> +					on_list = on_profile_list(profile, head);
>  					aa_put_profile(profile);
> -					if (rev !=
> +					if (!on_list || rev !=
>  					    READ_ONCE(ns->revision))
>  						/* policy changed */
>  						goto restart;

restart: does not reset candidate, candidate_len, candidate_xattrs or
conflict.  On rmdir (or when __replace_profile() splices away the child
list), the new !on_list restart can walk an empty list and fall straight
through to aa_get_newest_profile(candidate) with an unreferenced
candidate from before the sleep.  On a restart where the old candidate
remains on the list, it can match itself, set conflict, and make
find_attach() return NULL (unconfined execs stay unattached,
x_to_label() falls back for ix/ux, and plain named transitions fail
with -EACCES in enforce mode).  The existing revision restart already
has this, so a separate fix is fine.

If this moves to a counter under ns->lock, note that
__replace_profile() calls list_splice_init_rcu(..., synchronize_rcu)
while holding ns->lock, so waiting or retrying while holding
rcu_read_lock() can stall synchronize_rcu().

Thanks,
Guicai
