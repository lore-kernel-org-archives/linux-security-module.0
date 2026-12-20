Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787645;
	b=IGAZ/cWEE4U9R1tdRAwEq0uOjqzu4vDJvyTgM7HFW8zppw8MNfRXQQV1H0166R4NBZKP
	 WtI2KTmtsrEfq7dfq93fO0lNysqZgBfw2pJrHWBRzRiVLzTVETjDeRAyor+rVCZOC6YoK
	 lS8EfMe3o9aPD9VlLkajNTjg91sjPNB5H1WeXDWO9RaxVVQre7ETCqPJH9giw3NjkcUzP
	 E691jid95TUnDDcJru7YUxCzLSi5OyE2wSvIVIHzJq6obqcqEFT799VcMhYZ5ib2GORA1
	 G+2fp7x+oWJt25V3q5Hj5DC1m+HQAEqnbGhK7Z4HRufgsJxY1phUJGhzw2/yeCjCVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
	b=1gq6AeZr3mgVtKTpry2uyiZ1ZQDixpbFXqn0ybnPiKrnB2edJJhm0fGuQubLfaqsddP8
	 Zk6FMIrjdeGohddjI3EsbQCYVTWjpBy7wBsKjREfrvBzepk+vOn2WbYRc2+h2XnK5alXP
	 +vgKzO23nZSa6E9/w4KUwJSSYSPYlEXh6N9dAYznMd8sEf0c9oSTGupcnJuCgOY1CFoml
	 /9X30vmbhdn8zONn5FeITpbRohNiYBtIHwBzRJLnIg7qN+zLhMWL9Gz5HfNr9eG2r2xnN
	 WlgE7Ew/kfHXDc0Co4qzA15KYfSb6/zOMOsi2JmY3O6nSlIFZG/1xNByqlsimbwfbKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC39606A682
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 17:27:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC39606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HRixpeG5
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso4214475e9.1
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 09:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787643; x=1798392443; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=HRixpeG5ptoy4V9/5JHLPg5M3Hq9X9qF+CsuPmo6G7/94Pz5UXjUwFLRAHs+MPTdZb
         9T3TY5jmBTh3uaSkEc8Ttd7v+yaS8SNHKR3GFectAp0+PNirpw1ha1aFEiJ1Bfq7cz0I
         2HE5A5X/o2MPFPKcHLiD3jdWlB4pEgorzDXB4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787643; x=1798392443;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOD5H2VpYNr+hI2kUfNSWY81g8UvspZw/7+vZuLXYd4=;
        b=tuYV/0RThoptK+AEXijQ7kWY6EpuAuZADCzyviEXM5LEOnWf+VrS6RVddVzMDWiXxL
         05c+IY90GJrFLNlyms4CHBSAm/U/W0bb6Y/vmzpUWpZQkXBgXvqJZCd8KC+Ot4qGAPYt
         z7PQgZW6MMtvCEiTnN/Kv1x4YXIPqwvY9Xs3+tp316pj7NSquJEbbAwMHrDfqmVyQ4V/
         kYRscoIPYRegy/x/djzi3/XQB3PzGwJnBClt/Cdm4jjUpIkWl94eR1GeGDJV3DnZ8jF6
         ZlXTxrP1jZ5jP37JNPiv5EgJTYipk6Sfst0gL94wdTnJHnc3Gldkr72IRpA2eb2MiXOv
         A6QA==
X-Forwarded-Encrypted: i=1; AL+hErHGIkE/1GK/v93lsvUhvABQegXbGp0APAffgJPNjo8xM4SKWEBTk5p5eSGRCSY+cLFBNb5mJpztqiZHrVrKrmkv1K74YwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9B68MyzY6tuD91REykX4QngS3L0RP5U3qvLiGNJiTK8qUG8CS
	p0jcWSwBzUt4U3BfnP6FZ5wV0v8j3q7qWfoNqkynYyKqgSLSzJsCV1igIShBScyOsEo=
X-Gm-Gg: AZFdTZcGEYPJIkrimKjKe/7mQNSxWAboL7PkQDMnkO6o5aA8cniUfTN6GwmWxyYzi0Z
	LuEtUJoWD4LXGE/c/bNU6iHVu3alsaDhRUWMqpkzqzAL5QDYk7WIKK7vfDuZMeEVknFcaPt7yCC
	hTZllD0VgedVNt5md9azdtRENvJKY2ND4eQW1H2/AYE8FpSHaupsnW6KhJcchim/XhjKIh3UA9z
	R1tymGHk6Rp5xbmlrqoRZLzKQDC2bwpA7aFBeMRrvDVYYBJpX5VXO4yLHumzqGVc5kh0mG5GzsM
	N8VZLp16AMtpwu/+0Jmmm1ksVEPEu463cJ/nWII+5LWTN36gzkub8bomVIQyHo+Lzuu0T8y2+if
	eBHIS/XGjA3z9RiPCOOCvZXBbhaH+Ad5ux0RSkoAi0/dvZqSEle/+URIx7sNNGtiA4Oo5dHKOeC
	126fF/70ZrmgEJ6ykT5U3MDCCcuJP8OOLHG6n87oPBTazW22edDwwUU7ne0r2Zs6vmHvpsWB3Yy
	7vF5aMFsHlCSxjcptGY++jOvrx/zykRSyJk8FtERErnn4oY9ITjFEFDoin6MQmaWOwqjDVt+dPU
	2XWUAQda3uBDNa7r8ggG8yENXpsdymGyj5iBz0Z9wzrhhru7v7nFuLJiLTazwcYUirCjUy1MKjR
	20U+yo9/abM6UH1SB2/4P9xgdqRVUvRBLVn51zEAwf+/KKyqlCKih8/gswYZVE33fyZt0g77ZTU
	53ILjlGKmDuPR7RH+VY5pUn1OUtIBkRxcqXSRO7zi7ftOa33xuYBV8OM4Q9gTd4lQ3vZ8HtFGnY
	afFgkq/QmZ3cRQaHElH8IbspzmAer4TjWmaWwcNVwE=
X-Received: by 2002:a05:600d:2:b0:4bd:bc2e:8bcd with SMTP id 5b1f17b1804b1-4bdbc3dd15dmr26898835e9.11.1797787643438;
        Sun, 20 Dec 2026 09:27:23 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm64234695e9.1.2026.12.20.09.27.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:22 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:20 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 1/5] mm/mseal: move MSEAL_SYSTEM_MAPPINGS to mm/Kconfig
Message-ID: <bf54fdd073a21193179849c7d952830960c993dc.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

MSEAL_SYSTEM_MAPPINGS is in security/Kconfig, but it's an mm feature,
it's implemented in mm, and changes to it need to go past mm.

Let's move it to mm/Kconfig, next to the other VMA features. No
functional change.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig       | 21 +++++++++++++++++++++
 security/Kconfig | 21 ---------------------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/mm/Kconfig b/mm/Kconfig
index b0b8bbf8d9b6..ceee5d051882 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1346,6 +1346,27 @@ config ANON_VMA_NAME
 	  area from being merged with adjacent virtual memory areas due to the
 	  difference in their name.
 
+config MSEAL_SYSTEM_MAPPINGS
+	bool "mseal system mappings"
+	depends on 64BIT
+	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
+	depends on !CHECKPOINT_RESTORE
+	help
+	  Apply mseal on system mappings.
+	  The system mappings includes vdso, vvar, vvar_vclock,
+	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
+
+	  A 64-bit kernel is required for the memory sealing feature.
+	  No specific hardware features from the CPU are needed.
+
+	  WARNING: This feature breaks programs which rely on relocating
+	  or unmapping system mappings. Known broken software at the time
+	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
+	  this config can't be enabled universally.
+
+	  For complete descriptions of memory sealing, please see
+	  Documentation/userspace-api/mseal.rst
+
 config HAVE_ARCH_USERFAULTFD_WP
 	bool
 	depends on 64BIT
diff --git a/security/Kconfig b/security/Kconfig
index f7bf6cdc6229..1679e8d009c3 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -49,27 +49,6 @@ config PROC_MEM_NO_FORCE
 
 endchoice
 
-config MSEAL_SYSTEM_MAPPINGS
-	bool "mseal system mappings"
-	depends on 64BIT
-	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
-	help
-	  Apply mseal on system mappings.
-	  The system mappings includes vdso, vvar, vvar_vclock,
-	  vectors (arm compat-mode), sigpage (arm compat-mode), uprobes.
-
-	  A 64-bit kernel is required for the memory sealing feature.
-	  No specific hardware features from the CPU are needed.
-
-	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
-
-	  For complete descriptions of memory sealing, please see
-	  Documentation/userspace-api/mseal.rst
-
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

