Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690659;
	b=Uhq9o4lTSxJGWWNMBBUWGpkFTQERyn9tj+86yoMKUsaIQBsE47A0hE6bE2wxBurXIIMH
	 MtLccYzhtuWPJZZ6e4/GAt0bRM915cokyniVkkAaJLB7SHMv8SQzT9lV+e0Mp2z158dHY
	 nCqwUJ8auTqI3SR8IcaaKN14gUvwhUiwQ5vDGwrnErrLXiTfFLf4Td6W6+MyafT5KxFf8
	 Tme4i0zBD3LVke6zS9ECLBKPIBJEcYV6oqVgzFeQAQbY8IrFCf1Iv+QDAnO65wuGTa81+
	 PbRQpYy9T7HnNhe4esYe3wgJ42BJEN2SnkBSnql4x+fstfiMJ03DX6h2g5eEwoc3L9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690659;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=EVISOI9fJ9M7FbfIkcCcO2XzW/HtPeK5B8t+mmPwtPk=;
	b=hNnOSdC/UPf5+5/IE1cZViMGfOR3N5fNT7DWE98pvzZ1CMionsQ6srJYSfQS3hBFKwaN
	 jeV7KsO0yhpExCiVYtsZFJFK+3W2E9CNOG0ffiUzJalTJR97D0cBA0azXSPotjMX2WqqL
	 LdBHgGeiGG3gkVlsVMGbQPXiQtdOdiZdOOrN8e3TVHBW2Jsou91R9QVMNOH+IVNxd7kdx
	 LCkDafIaLAUADNFozPL7/cbAU+/6bR2Z3LhhRhY3bNhu2rjvYKpO3M7B1eG5325EHyzo6
	 F0cFKhhjB7wAt4iRskOAjO4fQYenux3MnBKCAUz+/rRDXPjP1qzCFp0pPtu54fChmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA38606A339;
	Sat, 19 Dec 2026 14:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA38606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: c93b5332fbb811f19a56ed5b684f684d-20261219
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME
	HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_UNTRUSTED, SRC_UNTRUSTED, IP_LOWREP
	SRC_LOWREP, SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED
	SPF_NOPASS, DKIM_NOPASS, DMARC_NOPASS, UD_TRUSTED, CIE_BAD
	CIE_GOOD, CIE_GOOD_SPF, GTI_FG_BS, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b097ab07-9358-4614-95a2-58abb7cbfe99,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:b097ab07-9358-4614-95a2-58abb7cbfe99,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:73fbf288fca1030d679f3ba8ace65a77,BulkI
	D:2612190326227ZLC67NP,BulkQuantity:1,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:99|1,
	File:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO
	,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c93b5332fbb811f19a56ed5b684f684d-20261219
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.123.78)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 163599452; Sat, 19 Dec 2026 22:30:49 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Kees Cook <kees@kernel.org>
Cc: Guicai Ma <maguicai@kylinos.cn>,
	Shuah Khan <shuah@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] selftests/yama: add ptrace_scope and PR_SET_PTRACER tests
Date: Sat, 19 Dec 2026 09:30:46 -0500
Message-ID: <20261219143046.916937-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <1797489534.f02b99e428f2d620@kernel.org>
References: <20261125125944.1768182-1-maguicai@kylinos.cn> <1797489534.f02b99e428f2d620@kernel.org>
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

On Fri, Dec 18, 2026 at 11:26:13AM -0800, Kees Cook wrote:
> Oh nice, thank you! And thanks for testing both of the fixes. These pass
> here on v7.4-rc7, with and without JunYoung's fix[1], so I'm going to take
> them along with it.
>
> One more case that would be nice to have: with that fix, a tracer keeps
> its exception if it calls execve() from a thread that isn't its leader.

Thanks for picking these up!

I just sent a follow-up patch[2] adding pr_set_ptracer_non_leader_exec to
ptracer_test.c.  It fails with -EPERM without JunYoung's fix once the old
leader is freed via RCU, and passes with it.

[2] https://lore.kernel.org/r/20261219143035.916827-1-maguicai@kylinos.cn
