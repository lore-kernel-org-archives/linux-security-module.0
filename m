Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861074;
	b=R64aTuV+mUj02Yw+D8hiZbzgicHjq+1CJmswwr9m28y2EfCqSy+qzcMrdr3alzC57BOF
	 lNgihIy7CXfq9+J3tN/mPBIAXEyOB+PT7s6Dj5+d+mhwxkESLgY4tzrq0rBah8sOwr3F+
	 TNcW5DYgVX1iLi1aH1yVhseBhlo2eGyqLuXV+gTKeh4WTyelaiyeFPJA0iIJusjar8Ywd
	 LiyZQu6iyPXPGJZc7y4M5rzEcdSa/ZXbNkdi46bbVwuorSu/+/3HBCzL6TaM3jyl7f+8X
	 LQ5rBBvhZxY84OK70/nariay/9cNfeic0k2UYwYBSe+giDH+kuw4dwhogC7N2kp47xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
	b=Fp+vk/TsZPUI5U80N0nqJ0NPjWNtOaV5v1+kxI5JOXBvWI/eq0WxGY7vStc3s9/B88Pp
	 9Mahl+A/WEbiD1P/9JzL0Q7nM/o3mr75XvRM8tfo++ZEEGLvv9a+TcN5UvdrY3jQjBDpg
	 m+ftOB+HKSJoQhuE7Vwr8VB5LSudnqW91ujhdlZY1/AA52deZpdNW5tahx0DUCTtv1VOr
	 IM8EzzvGbRODXZKPh7pLyds/VPix+y8+j08bwNaabO0Yp6ZyiIKWN4MMNi2Hk/QH4EdN5
	 z7SeQ5/9CHIgBTewFaLYsijjehHqZWfezKR25Rjulq/0qSKn5umDdrYkXdrQNdbkhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7ED606A336
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 13:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7ED606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xp06NSQk
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f596345d15so8811915ad.1
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 05:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861073; x=1798465873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=xp06NSQkODmKczYWue9+54ceSPIRCUa+Dd89V+HQqr/2ljlANPDjYBDYKYQ0q7vUUc
         klKOzRGUuqjA7Cs0ngtW1I8VFoWw9mJxsRXHHD4xZ40KvSe7sgjicWQ/PQZYjwn0Vd0f
         iyusk2afvxkgcu4dZsBcGzUlVGjwPO3j8OFazLf51UWzjauJBIXA/ACJU+JMucVya8d8
         iHJ3dcABPupdWWfj1RG8pLMkOh+UMWgTvqsmXclbQcn/LV735zfgHgZEkqmHN5dkjlW+
         njkwr0NZ5C5N/AIkqa99K2jR6kQ+6se09YE4nfGWzk9vs9cqwEhwWDLa+GsT/yx7fzIK
         UGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861073; x=1798465873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4e3Gx3yZzqOcZNoDLlNZmtgmJel5Ao0V3kBqXk52TPA=;
        b=HWd1nRUqIGT4gMbzoO6eJkrpI9VhLCoVAbeeaX+onqNIdjVYFK2G6rgGhXLnLd1Rwh
         4ed0bxdGulAW89Yf53Fx072PImjQ4wnjFogYTOGgbSpHkkl3PNBFbrMdym1Vrii3zles
         WdZn7ogCcne3Kes3KDqfbEQPmIth7UWWASC11OoNXtgLW6UVA5rDpO2O77x2tXXXzbUv
         zHMr4T6+2UbLEckTuRa403pqY+HvSiwCapIjGLJB1uUa/PM96DEZ1uJ+IIXfZnRxn+Wt
         XcnPOWpeaYooCxZKjLY0y9emdEwaKLnMCc8COC2Nzhztf23+jsQ3gAVQPlyKKvF5f1rN
         TsAQ==
X-Forwarded-Encrypted: i=1; AL+hErH35r2DWN2MWi6XmqiCOynOF5TvdWecSxb73i/ZbcRK0KmWvqfCjqWx+ezTMyBZApqnOCt5fqP4IvmqnJ+NLvzUq4Auiiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2KG5z6Er3EeOYmIwNyJgtldZ+GIriad1oGDtb5NWfFvi65KFN
	+0JyjZvuzQ5/d8DXQBN9yeoFi0KKws6woj+v1vXOL3Jbh63ZecORO1WA
X-Gm-Gg: AZFdTZevO+7UAJ+PxVn1xfFRwif8k+LTtWfjvKkn0/aFB16523qFy7b8adzdgaPmx0o
	qC0L+7M5q0G4hAe0/V9NyImsC7ATUipsSmupQRg01YvyIChIl5g6Bf2x0YNp/hpIZKNTofn5lJG
	OKU2sGJ3BBrCgm1zXZjH3K9LUIWS64SAmdQEk/ujtXApTm5qGZQ/9NJdv8KtmFPoQ+NjnDA5tqb
	raKtUFi0jdzCB6L84r/yxLCDj2ciwCoyQmFvO1NpJPK9Guobp414DUjzSY3+IVmWBvAszVbOuCQ
	fHEuV+cDtZyLkmEvqs6vab9GPpGqVEg8ZPrXoBSN/SOl76eaJnvkeTqKL8I68gHL0VCG7ts5EUJ
	Fx4t8ofed4Kz1rnXPBQvOTjZDEEPa6Dee2JU5PdgR8K4+UXsnUr9i65wg+V/0bou2bDvNG9ksZo
	UwmE0/4zbhb9fKhVg7mBYOUYSkDDX+7nF/bgDTO+u/8Tww7PLVvAfq1GggK2prJ5cm1xhOF+Xcn
	8KVVapTHC6ROcG6JNbri3RKwKEfdphxxP25/xhool/crzv0JY+BfAocllAkIwYx0ET90BhtJizq
	+HWPDVR3ov03j8JL4VkULTu+qL7bj2Rdpl2WaxOZqLQ9TM3o3iaL+8T/UMGPBgNwnm/1Fs75QUp
	tVhXbSmyVwhjW6xPlwcKaSbs3s4pFEJ8FQHMdRT5A5xbAfeOrPIo/gRU2wqFhaKRPDvZk5mhdBr
	WnhO/kPT/mh0ao4Yx+xEG6aVbVTJVhY/FV1Q==
X-Received: by 2002:a17:903:3888:b0:2ed:e35b:7ef with SMTP id d9443c01a7336-2f58ccae237mr57647955ad.29.1797861073153;
        Mon, 21 Dec 2026 05:51:13 -0800 (PST)
Received: from MSI ([182.253.151.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm46403945ad.25.2026.12.21.05.51.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:51:12 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Moore <paul@paul-moore.com>
Cc: Jann Horn <jannh@google.com>,
	Marco Elver <elver@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-perf-users@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>
Subject: [RFC PATCH 0/2] perf/core: Require PTRACE_MODE_ATTACH for stack/regs sampling
Date: Mon, 21 Dec 2026 20:50:59 +0700
Message-ID: <20261221135102.1770-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

Hello,

While auditing perf_event_open() against Yama, I found that under default kernel.perf_event_paranoid=2 and kernel.yama.ptrace_scope=1, an unprivileged same-UID process blocked from ptrace, /proc/<pid>/mem, and process_vm_readv() can still dump up to ~64 KiB of a sibling process's live user stack and its CPU/SIMD registers via PERF_SAMPLE_STACK_USER, PERF_SAMPLE_REGS_USER, or PERF_SAMPLE_REGS_INTR. This happens because perf_check_permission() only checks PTRACE_MODE_READ_REALCREDS unless attr->sigtrap is set (commit 9d7a6c95f62b), and Yama only restricts PTRACE_MODE_ATTACH.

I noticed this gap was already raised in KSPP/linux#117 and mentioned by Jann Horn on-list in January 2025 without a patch proposed yet, so I put together a small RFC fix and kselftest. Patch 1 upgrades perf_check_permission() to PTRACE_MODE_ATTACH_REALCREDS for those three sample types (and updates perf-security.rst), while leaving self-profiling, descendants, PR_SET_PTRACER, basic/callchain profiling, and CAP_PERFMON unchanged; patch 2 adds a kselftest covering Yama scopes 0-2 and CAP_PERFMON.

I am sending this as an RFC without a Fixes: tag because unprivileged DWARF unwinding (such as perf record --call-graph dwarf -p <pid>) and register sampling on non-descendants under yama.ptrace_scope >= 1 will now return -EACCES, and confined SELinux/AppArmor/Smack domains without CAP_PERFMON will need attach permission. Happy to rework it based on your feedback, for instance adding a tools/perf error hint for yama.ptrace_scope or gating it differently if you prefer.

Tested on x86_64 (commit 64d0b2eb8742) in QEMU/KVM with GCC 12.2 (W=1 clean, checkpatch --strict clean): in a local reproducer, unpatched leaks the sibling stack canary, and the new kselftest fails 2/6 across 3/3 runs; patched returns -EACCES and passes 6/6 across 3/3 runs (non-x86, Clang, runtime MAC policies, and the full userspace perf suite were not tested). Per Documentation/process/generated-content.rst, AI coding assistants (Antigravity, with Claude Opus review) assisted with auditing perf_check_permission(), drafting the patches and test, and running the QEMU tests.

Link: https://github.com/KSPP/linux/issues/117

Thanks,
Elvand Lie

Elvand Lie (2):
  perf/core: Require PTRACE_MODE_ATTACH for user stack and register
    sampling
  selftests/perf_events: Add ptrace access test for stack/regs sampling

 Documentation/admin-guide/perf-security.rst   |   8 +
 kernel/events/core.c                          |  12 +
 .../testing/selftests/perf_events/.gitignore  |   1 +
 tools/testing/selftests/perf_events/Makefile  |   2 +-
 .../selftests/perf_events/ptrace_access.c     | 509 ++++++++++++++++++
 5 files changed, 531 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/perf_events/ptrace_access.c


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

