Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795889059;
	b=WBGXxH99cVcANZxO6UmnAq7sIpzFQKu1PH/KEaNfQqpa7Q+zTtv1bN9wSD0xdInHq6nb
	 QzaqKxDjX8CJ+2pYCKQyr/3dwX530CecNGdB++tDT3Ht+VJGuqjF8aC/w+m1+ST3eEi8O
	 O6Sn2qs0MpGdtoFkl6RkAt+rUPKLcKqERg4NCY+KeHZwnjAqrgDNZ3Qpk20+SKrNgjH+R
	 DjhJKnI6onQEtyfqlmVfL77bXfvxH9OQ07T0EAZqaJTslGELHZswcqyrGXdxkYmghf579
	 fZKHw54yu7fb/JD29WMoJeZASMzd4F1OAgaZNzWzzeInQXO9My0Yvx6vKn6UruSCneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795889059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Dw9Gyl3RSNvLwXdkQI6p5R1M3+MUTW3fNVh+OfmnI2M=;
	b=RtJzS/RxmjH5sG49+K0haTVI5gP98W8KzGz4jXmo8VVXCpXHlklHfkdrou8+buFfliPg
	 OPp5Y64PGOT++QlhQmrX+tpCwYCsvIUiPbX68FpvnjDgtXVZ4LtXKDQ802HwbwrkXW3zf
	 wzfcjDgZ2V/AIAg/nfysbpi/Cl3VpGTPDiosGOiVjIvIu8qUIJWsU3PwO/UsTnaHAZ8ti
	 CjE6eEaSRWABIdjMY4RhBGY4nxkVA0wMlpoG4tnEfvVaDDZwNOBdlaGollXuCw2tbpeVd
	 ZfP/rvkapJ8QI12kVk9qLkk038W4vumQvkzxvTVNS9ewCEyaz1nuqj9tQARWKo6vWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PNlir5r3;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777B5606A31C
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 18:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 777B5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=PNlir5r3
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4d26094beso76273437b3.1
        for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 10:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795889058; x=1796493858; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Dw9Gyl3RSNvLwXdkQI6p5R1M3+MUTW3fNVh+OfmnI2M=;
        b=PNlir5r35h05sX+HJLMTi4E/LPA5uMx+W+dN24hoaiJHyJUO8N11s153j8yZsBANtv
         rtA4qI8b+JzQDHPbbF22O49HWl6oS7SISBA306Jx2RDlnuPLGTuLqzZc+YV0q6F5uW37
         iM5yFN1cY2ahZpHFklfbS1i6nmGip6DmehHg8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795889058; x=1796493858;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Dw9Gyl3RSNvLwXdkQI6p5R1M3+MUTW3fNVh+OfmnI2M=;
        b=E4GDWRr6X5XGf55LgSr1GCtxpj4EBqlSTiZ+vdP4YDQwA3gVQ+0u/2b59Ya1zwTBqA
         OLA/dg8crXTHgPGzyLLnWSIz57HVSlEf67iqSVWq1nlgy++OuEJ8bwSs3hYpBL6juDJo
         KFdRppGFoU7tGzlQUgJqzZu8tdGf9FMifFAnvyfVKkxVQnbas2MvTTCDNNRMq32q95Lv
         wWM4MRq4d1svAgL1G/uqml58IApk2RlUnKSOyNOhUohlptQGgiMkUlaCtLq8Q8mTrGxQ
         Amm5AJrTM6WpJOG1K5TqXweSpSN2GLuVDNamsyFhFjBwpgqb42gY53CJkWZ/SzWnrWTx
         Bvlg==
X-Forwarded-Encrypted: i=1; AL+hErEaS27HeWS5oJi+Fn+7hQfIAlPIcfGIEdYaIY6ghQtaEDk9Eb1wHSO1mME1YULxfnvq4bP4AbCxCkZ1/SvBWGwE/MOK8GU=@vger.kernel.org
X-Gm-Message-State: APuU4Z91BqWXzgGBbqWPnxL825SZx9l8mA71244Uc99YvUf826y2vbhw
	zLum+yE1lf8KwrmInXNpabhblk2jJIboD9s/ornsJN4BEV+g6atZd2xpfi4XjiaVFzE=
X-Gm-Gg: AZFdTZc/6ma9J9Ojqb2qoSYYwesx4kBjxFdqPD7YBzIXiaQ60fT7eqfYOYUPWwfQPZR
	HcJs+mkS+EbCVnIl9oJuWK0mJgXGEcgrDqhe6SyQ250paDAM5KkFzzaJdsZHkWKPYl3bInWzmZ6
	QAC7rreDYI2ZSzLXCL9SVz+dfWesRsOxjp9z/VKKs+YMlp60tEN0tpTIyC+8AmSnkICetNXV89y
	9f38eBY6GIkaxu3G/6WiMkPGrTlmcTu9yvc9lJO6uBbqFm6TnIiRebov65SBOQqG4/45iXubNkO
	9Cg3K+p15nEXBl/UjdUPb/G/phnBsRl5FoaZCt46V6kyh7dTGk3yCqJol5CUB4SzpxSkyJ+9txB
	pMgXjYddUvwj6cdTCnO2yMgIZJsWAyeHaBeIOgWNos1Rh6dwxA26po9YLJ5vXCtHg+cO+KCQFCk
	W68jPJO4KShM3UfZnl0xHRglsz2KCLrr32weSYiQQhMsU1QUO+9DDa95tU60GHo1ktvQIUHW7yi
	zoU+SRK8j0H5vCLUWh5kbI1ZRGxxD6/QTJdROiaXXBFohG+nkZgoRU/vtxiKVEVNvTLFMURka9p
	bQ/y8dbNndL/qZXdTWW2FFBvpD9Pk4CP3I3ai6dajFZvcmmFewwZKyoyQYF7rWBI17PgiDUQPU3
	wW+V5E7AbO7pJEFtAYGYDhVAYckDrCc4nlnLcvcsCMW2sc7igV4rMDQr8WU0ZwbU/JJPjasdSTX
	ulHquNOy52Xy0VnP9gbaIA1L4gZw6E4m0qpn8H1fcv1+muN4FiC04vvnYQkdpYs+uRXvzjgAi9B
	LAdD0MYTXOTXLqMHV8+JyM=
X-Received: by 2002:a05:690c:6e93:b0:8ac:46ff:d376 with SMTP id 00721157ae682-8b5204a183amr134376327b3.28.1795889058390;
        Sat, 28 Nov 2026 10:04:18 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520354770sm110033017b3.42.2026.11.28.10.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:04:16 -0800 (PST)
Date: Sat, 28 Nov 2026 10:04:15 -0800
Message-ID: <3c1a731469fb589685dd2168f7c8def736d806cf.1795863061.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] tomoyo: Drop FOLL_FORCE from tomoyo_dump_page()
To: Kentaro Takeda <takedakn@nttdata.co.jp>,
    Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
Cc: Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    linux-security-module@vger.kernel.org,
    tomoyo-users_en@lists.sourceforge.net,
    tomoyo-users_ja@lists.sourceforge.net,
    linux-kernel@vger.kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

tomoyo_dump_page() reads the argv and envp pages of the nascent exec mm
with get_user_pages_remote(..., FOLL_FORCE, ...). Its own comment says it
does the same thing as get_arg_page(bprm, pos, 0) in fs/exec.c, but
get_arg_page() stopped passing FOLL_FORCE in
commit cd57e443831d ("exec: Remove FOLL_FORCE for stack setup"), so the
two have drifted apart.

FOLL_FORCE only matters here if the page sits in a VMA that is not
readable. That can't happen: tomoyo_dump_page() is called from the
bprm_check_security hook, which runs before the binfmt handler calls
setup_arg_pages(), and at that point the only VMA in bprm->mm is the
stack VMA created by create_init_stack_vma() with VMA_STACK_FLAGS. Those
are built from the architecture's VMA_STACK_DEFAULT_FLAGS, which falls
back to VMA_DATA_DEFAULT_FLAGS. Every definition of either in the tree
is built from VMA_DATA_FLAGS_EXEC, VMA_DATA_FLAGS_TSK_EXEC or
VMA_DATA_FLAGS_NON_EXEC, and all three include VMA_READ_BIT and
VMA_MAYREAD_BIT. Reading without FOLL_FORCE therefore works for every
page tomoyo_dump_page() can be asked for.

FOLL_FORCE is being removed from callers that are not really ptrace so
that it can eventually be renamed to FOLL_PTRACE. Let's drop it here
too, which also brings the code back in line with its comment.

No functional change is intended.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 security/tomoyo/domain.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/security/tomoyo/domain.c b/security/tomoyo/domain.c
index eeaad421f15b..444e884722ee 100644
--- a/security/tomoyo/domain.c
+++ b/security/tomoyo/domain.c
@@ -925,8 +925,7 @@ bool tomoyo_dump_page(struct linux_binprm *bprm, unsigned long pos,
 	 * (represented by bprm).
 	 */
 	mmap_read_lock(bprm->mm);
-	ret = get_user_pages_remote(bprm->mm, pos, 1,
-				    FOLL_FORCE, &page, NULL);
+	ret = get_user_pages_remote(bprm->mm, pos, 1, 0, &page, NULL);
 	mmap_read_unlock(bprm->mm);
 	if (ret <= 0)
 		return false;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.56.1

