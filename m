Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183370;
	b=3IfhKT5PZ6MtZ823IhoFsyHpJ+W0GqMGWRuAenlUhYyGTJ70b56AEIaVM3t92aAgT+Mc
	 bl9orZY/ViqyQBxGwXgyor7yOGg/tQdKYmiYaOcKTglmOp5WYRbtsAjMjOa8Kvae3IhJ/
	 uCsWCfiz8EdoP+Qk95IvG6m60mt0iQ7A5rV7FdnA3BSLiiZ4IGhdEZjdlzraDmiPojNDO
	 iAP+GCmI4wjCmU0FgyE4xM7/E9NZTAha6QUFQVf0nVB0LLP34tmiw/ZF1NgGfNL04Ig6D
	 KrMDy52PquUd41TgTxLUK8uqpF6yQUJlq0ZDORrKrHSQImUsEuxC8RofZ+0OLUlejHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=rOZ79hATq6sqQcy+9g7YChu1WIxx2cSVyCSFMhHs9Ai7QEGCOGO9eeUO+739TWR7BnxY
	 b9xTFP8vAj+e1kB9kKjDCPkwmkTcSjMxsxQ8gOH4bhbF7Sd7Wh0nnK+CKV7a/5gR1lbO1
	 Sk6JdXWMwOB6OPaqPUKw2hEWCvZdmfeohSM3Ws+3Xn92Xe1PmMi9WbiW+UJWA1sDd/dtt
	 TMi9jH/SbDT2tZH+fr7KEy7RqgJ2bqPy+ztVfK7+KAcejrSZQJ+0gUu+lIgY/Q8DSKOPy
	 c01CusNbTiggfMrySn0vfJOP/Pt0rrBjyeO53Cs2/tVJ1hvCyD6KZMGWFcFIDKIF9MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E47606A323
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E47606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde827b7b95so4525187a12.0
        for <linux-security-module@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=biTgxt37XjABnT4NN3iHXN8DcQ5/6Yv2X7EqjCAd8tdtvr4YKWB1HelHE7pTXd61ko
         G9gUDnagYvV0Y5vhOcOuJiqNJNvlruCyK+JVLPkVp/1F1H2GozQnDnCdwHSXbGID9Rhf
         2aCqetx0HOg8ahH4+DHLae8VsL3TQI4Z47Cg0hh+DzyKXRrMVw9Bl3sV217K8+n8eYsW
         LjYwgDhy0AOdMEYF/U9liKPRwxlc2xh/rjAs0nosG9N/EIYSUXUqyK7AKAe65tUTZyU1
         noupz6uKRwOenXTCYRDyM/M/HuM/vDe5KLgrHguD+kZvxTFL6GfLMNIAa4NhpzTwU3mP
         Gvyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=zO6xl9Ytl7Sop806knb1MbJX63xAf5aS7B213wYr+xg=;
        b=W0Ssy5pPOEDZI6eTV/1hwiR9b+apAoGnDA1/piQSpUgyDBYOPUoGalLRBlW3dHx1bT
         m8084jku/LToj2waSktehXpF6ymOQ2UJLS7gbVkqkD33HFdcwtZZGHPBK3elAS7ilaW6
         kDKy7aSSHL7J8+tsM+002Et0igHJ1nFO4HgJc+zOnSTzqUJb8CPvrXdcbm6VEIuOfjWt
         ETxeqzchIPzBURpdel75wqK6G39jsivfUe0T92ZPxebjiVv2+aP3lyOCHk3s0TH9eb5B
         RBDQkrrrF5HTJstRRlSTA2ynbi/dQabmbiOEqoMSCLivc5s2Kd13PEXLdL/NIOq4kTI0
         hMjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Fel+1urusKt4VB1nWMvWNaZJB5spi5SgTVs7BkybE0ERxtXj81f/xo5RjuXOv8icE1
         U6mltl9QrZ2/v1r8kB8HIAtTi4rwa1BN77hLHsBmUw/szK5wtC0v3V6sZXE7XOTapxQj
         KvTXLHieC6piYNts89rHdvr8BpcO6EmJcH1Eb5Xb0BhFPaM1ROyUV4aSUyjuiAX/btq0
         rpze+sSSrpQG0avaYlFTRwm23eBl5hBMElC5IBeALES+V4XGgZWnEhJnZfINljVb/93B
         zrjATNbnTFSYM/0ETloGTTn4hVpmxLRFvtB1uFASHLiNmTFgjmShn/SzyXrtQg7/+cPw
         tNQg==
X-Forwarded-Encrypted: i=1; AL+hErHZGVFaXZ6xPKQnngcvSZ9A7VG73/9vq/v4xnxLx+sARsQg0HKcXF4o/xzl/cm9Ck2BR91kWhWFbK34wv3SfkxK9YuTUjU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+GzugOzXZmFYsD9hqrhxBkCZb4OHygK61PE6LDLG65GBlo7QpZ
	oIO1lHXeqL7p6wBoa+rUGm7U9myKPcHnfAhm6C1Ni/fHfYXkWhbeA1FEh9crrpYb7C15PWrq3/4
	roFUDIYwiDODwAYKfjBG7QRtAfM6EujTcW7QmRLCA
X-Gm-Gg: AZFdTZdMRc0D+5guveNCiiF3SXEKFX40JbtIoYKx+woJ9UF8ZpFIQVH/rPYlo5aEiWk
	OnqaVIcAxJgzM4DhMMGeYZr/UJ131BEsfw/2keyxZpf4m1uhsxjKQmgDYNMrqGTNTVE4NuiMY1U
	OSr1B3HM/ns2shZlYpFWVnJwDhR/+sUBZU6JQ359VoTMhD6xHT69OOmspjWtztQ/SFZBO78o7y/
	91gHj5YoDpjqw2i/drRwExEYNEd4EMkhB1VBkX/I4sWG8jXYmxy+efoapXXP8TejGtDAmLLrZe8
	0VjNQFDCkDsV50ChDsN2memSdZMgoOJgNSGmXgOVgwneBD42FhFsYyPIK5LI99f3sb5zVppX/KX
	3fxcJybXKUkTgmpnEknpy2nA6kSVVe66yqAB6WpUJvD9O2jIMNc6boFawI+cbOCjsA5Uf
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
