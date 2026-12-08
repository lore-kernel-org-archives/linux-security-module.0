Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701577;
	b=FvneY5Q3yn5EDXcGBoGh0IEzXtczOE0BEbO/gNWN3RMwaWKUiwzlAD6kOalX9EK34WqC
	 nxDLsUJ2njSybw2jRyg9PbyAnozrSN8xpf+3L1f1z2w9QdpXrJd86UTcIrcJp4m7sRpRF
	 8R8Zki5nqXt2eAX9PnqUvw/Df7h+gQrWGvbhQm/cGcn2R+2//p695L6eu2OaBHbFiF8GI
	 331K4TqsZBJLTUxjgYizgeILRX9BD0MFus2/nDURIoXGptl2CY7/jz1LloPf+hmIP2L2y
	 xwJ8J36vhT9zmP1sAkS6mXJFQ2lONwT6zWwi3Qe16w8h7PaYD/XjKviobsjB4dokx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
	b=ojhHD0lb+uHuGeRRE7e/9FwxsZckzTeLt7l08Y0uVKdf8kePHPW96d3zvX41RQUfgS63
	 ITtVUa9hq7APOgW2NT7SEw6e/fc49cVppWjPG1bNJCGS1mx+cKVHzBsIy4eLVM7ThspYS
	 ++VnpxhXFO4vBoPIE7W0XBSfq+mCoZnegFXF3z88uWzcuMgGKaH6q5jIsXE0OMnGQAh6v
	 nuxGUnrJcHAn53A4JsxI/6jRh1RZ7XiiRFp9kVibxBHyFvRvPLRm3PlU04V+2nStLGc/4
	 a9kIgPXQQZT0OWe/xRvLE2oLEDEbHtUgXzzsvL+I8StHgh6iViC5PycY7Os9J+Z/VFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZUgLuuoE;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1280D606A334
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 03:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1280D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ZUgLuuoE
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2338600f8f.3
        for <linux-security-module@vger.kernel.org>; Mon, 07 Dec 2026 19:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796701575; x=1797306375; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=ZUgLuuoEi73lIcAred1mS4SzrWxWUJM72TdZA5lOl926Kjsy0VenSIrTa6UvJVysLT
         NpivbxgAW6+rDX/URWb4X+YPIyqR+qYZO0UnVFnAi4+j7aooHF4T1Yr5+0nrUrik/1Ig
         5LwUmsG88JenczX4txVc8lcxNxIYe9l32Aa5I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701575; x=1797306375;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gga4/HsdR2/u/ii9kAQD0+xRANM8Uz+ZNUJk1j7DAX8=;
        b=zngv+V+ZKNQbF9pZwd9Dj7jEFPacBxDQTy+pLrSu3KSHxijMXnIkf6MDNiG7r2MZq8
         Uk0yK0YkCT5nj5FSd6/jTILDPBX0OQLk29CGK1ECilyvPVU2rJr0j2ZLHKOb9hsU/qch
         b32a5ErhVcPU1AOAtgMtOy850EbHaSh0xQpxSJnYSLLEkG3pDX3C9hD/mDCdukRGcJjC
         jUl9RsJnv+/WiSkHLIx7r349IgCfKuo06tEcAqzfJ7+OSee21YjxsFiimBa93I7udbVS
         Aa2CbqZ/vvb5dl+liHIRT5RgAVkijux1c2qWvvwYDOn1vEyNp8QYPV2DaovMXTIBpa6I
         IFJg==
X-Forwarded-Encrypted: i=1; AL+hErEqGyeUy7/xFf/K7Nd/XS1tuI25PN/tCKGlgtMksLnLxT4KYAtckrveiq99yKW8isQdar7Trv2zPOsR5WIMJzJYegkazso=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNLbIBcH8lxkhacmK7PlGUdNkw+9HHUqcKIFvcVZjs+pfFNRiy
	mdZ3wRMoTIMQ6V5Ok36W9jlHnwij9Pfu57lHCZ61gsYF7Q23T0AX6Pl5avI7IypMvCc=
X-Gm-Gg: AZFdTZfv+NQh2dLRgrsifCblbh72zrAyi/bTtadBJL0iD5e6U8ic1SxL3u13CMBRE1J
	izOS1dEbqv9S5SOAvTMSDpr4izl9+SUldV1ky4377xbUvXV9ZyOmoyvpOHFWCJfGTqm0vghXkln
	QRMKqA7smDPlLSXnrL1f3ykOVAOLKcokfo1ejyfAjP/kyoyjUDiDPlHcyw28tLAzzz0YjxuMwjI
	V7qT1zPHnFN4IGWRtTDP0d0fD8xz/E7MYS8pW643FV9LKeTelkY31GMq3fqF3tryZscJhGt0kdl
	GbtFh+/Y0f5sRslFQzujLN9Y4hEAZQUx9r/IY6M/HC8kNZsHthSGkxctVhq4Q283OdqZcKyWvOG
	Xc+ePuy9xV9IfegF2tE170wSPA/W48h2xVx75+UhcmlpQ6UtVAHlO40Khsc9VnFbqwzKStbp+47
	5vulGjXWi2KeBGJLOxRa0s578IQFMmF0EvBKHD0ndwWLA//6sA1NkKryh0CGRGSgvy7bRbcNo4w
	zCdLr1+OS4CWyQfXkp1bYkjatkvzKGViqUxcNC4v+FQHfepNVnWl5vh33U1BmOu8PIPrEpasbHL
	vqylyiwDgKdzHz0sU5i5YglRuKqOOSbOlH/G1FIpuPzwmmqrid3YUgWqR7yI8jHD6UOWw9Kq3sE
	w9WoNYT/ZSRmyDVxEAok1snChW3zlXz4FeLUhv0GOhHIsc+VPZYLPf7aJHuRsrqnDJYDoNqdoOB
	OLgKuiH0D80+RFwj3bPUcRzATMgsmCxDZgQraVwfiJqkdaWrlx9CXpEg0okqo9
X-Received: by 2002:a5d:5888:0:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4d1e8dbcc7bmr24127695f8f.9.1796701575279;
        Mon, 07 Dec 2026 19:46:15 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm4900297f8f.37.2026.12.07.19.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:13 -0800 (PST)
Date: Mon, 07 Dec 2026 19:46:02 -0800
Message-ID: <fc20abc860f63154161465bcb7b0185ec90e1f59.1796692823.git.chris@chrisdown.name>
In-Reply-To: <cover.1796692823.git.chris@chrisdown.name>
References: <cover.1796692823.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
To: Andrew Morton <akpm@linux-foundation.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>,
    David Hildenbrand <david@kernel.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Jann Horn <jannh@google.com>,
    Pedro Falcato <pfalcato@suse.de>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    Kees Cook <kees@kernel.org>,
    Andrey Vagin <avagin@gmail.com>,
    Alexander Mikhalitsyn <alexander@mihalicyn.com>,
    Shuah Khan <shuah@kernel.org>,
    Oleg Nesterov <oleg@redhat.com>,
    Masami Hiramatsu <mhiramat@kernel.org>,
    Peter Zijlstra <peterz@infradead.org>,
    Jiri Olsa <jolsa@kernel.org>,
    Thomas Gleixner <tglx@kernel.org>,
    Ingo Molnar <mingo@redhat.com>,
    Borislav Petkov <bp@alien8.de>,
    Dave Hansen <dave.hansen@linux.intel.com>,
    "H. Peter Anvin" <hpa@zytor.com>,
    Andy Lutomirski <luto@kernel.org>,
    Catalin Marinas <catalin.marinas@arm.com>,
    Will Deacon <will@kernel.org>,
    Mark Rutland <mark.rutland@arm.com>,
    Huacai Chen <chenhuacai@kernel.org>,
    WANG Xuerui <kernel@xen0n.name>,
    Paul Walmsley <pjw@kernel.org>,
    Palmer Dabbelt <palmer@dabbelt.com>,
    Albert Ou <aou@eecs.berkeley.edu>,
    Alexandre Ghiti <alex@ghiti.fr>,
    Heiko Carstens <hca@linux.ibm.com>,
    Vasily Gorbik <gor@linux.ibm.com>,
    Alexander Gordeev <agordeev@linux.ibm.com>,
    Christian Borntraeger <borntraeger@linux.ibm.com>,
    Sven Schnelle <svens@linux.ibm.com>,
    Vincenzo Frascino <vincenzo.frascino@arm.com>,
    Paul Moore <paul@paul-moore.com>,
    James Morris <jmorris@namei.org>,
    "Serge E. Hallyn" <serge@hallyn.com>,
    Jonathan Corbet <corbet@lwn.net>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-kselftest@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-security-module@vger.kernel.org,
    linux-trace-kernel@vger.kernel.org,
    x86@kernel.org,
    linux-arm-kernel@lists.infradead.org,
    loongarch@lists.linux.dev,
    linux-riscv@lists.infradead.org,
    linux-s390@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com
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

CONFIG_MSEAL_SYSTEM_MAPPINGS seals each process' system mappings, such
as the vDSO, when they are created. These are read-only or execute-only
mappings which every process trusts, so sealing them means that a memory
corruption bug which can pass a bad pointer to mprotect(), mremap() or
munmap() can't be used to make them writable, or to move or replace
them.

However, sealing can only be chosen at build time, and it breaks
software which moves or modifies these mappings. This is not ideal,
since hosts which want sealing and hosts which run such software then
can't share a kernel.

For example, at Meta, we build sealing into the kernel for our VM hosts,
and we'd like it on as much of the rest of the fleet as possible. The
problem is that the rest of the fleet also runs things which it breaks.
As one example among many, Reverie (which our deterministic execution
tool, Hermit, is built on) patches the vDSO of the processes it traces
by injecting an mprotect() [0]. So right now the hosts which want
sealing need their own kernel image, and this option is one of the
things which forces that.

So, to improve this, let's add no_mseal_sys_mappings. That way one
kernel can be built with CONFIG_MSEAL_SYSTEM_MAPPINGS=y, keep sealing on
by default, and turn it off only on the hosts which need it. Kernels
built without the option are unchanged.

Since sealing can now be turned off at boot, MSEAL_SYSTEM_MAPPINGS also
no longer needs to depend on !CHECKPOINT_RESTORE. The option is off by
default and already documents that it breaks CRIU, so let's drop the
dependency. For the same reason, the documentation no longer needs to
say that it can't be enabled universally.

Link: https://docs.rs/reverie-core/latest/reverie/vdso/index.html # [0]
Reviewed-by: Jeff Xu <jeffxu@google.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/kernel-parameters.txt |  7 +++++++
 Documentation/userspace-api/mseal.rst           |  9 +++++----
 mm/mseal.c                                      | 12 ++++++++++++
 mm/vma.h                                        |  5 ++++-
 security/Kconfig                                | 12 ++++++++----
 5 files changed, 36 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index dce9b8f3ae98..3d01876de9d9 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -4606,6 +4606,13 @@ Kernel parameters
 
 	nomodule	Disable module load
 
+	no_mseal_sys_mappings
+			[KNL,EARLY] With CONFIG_MSEAL_SYSTEM_MAPPINGS, don't
+			seal system mappings such as the vDSO. Sealing them
+			breaks software which moves, unmaps or modifies them,
+			such as CHECKPOINT_RESTORE (CRIU), UML, gVisor and rr.
+			See Documentation/userspace-api/mseal.rst.
+
 	nonmi_ipi	[X86] Disable using NMI IPIs during panic/reboot to
 			shutdown the other cpus.  Instead use the REBOOT_VECTOR
 			irq.
diff --git a/Documentation/userspace-api/mseal.rst b/Documentation/userspace-api/mseal.rst
index 060c9829306b..0efdc5469085 100644
--- a/Documentation/userspace-api/mseal.rst
+++ b/Documentation/userspace-api/mseal.rst
@@ -143,12 +143,13 @@ Use cases
 
   If supported by an architecture (CONFIG_ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS),
   the CONFIG_MSEAL_SYSTEM_MAPPINGS seals all system mappings of this
-  architecture.
+  architecture. The ``no_mseal_sys_mappings`` kernel command line parameter
+  turns this off.
 
   WARNING: This feature breaks programs which rely on relocating
-  or unmapping system mappings. Known broken software at the time
-  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-  this config can't be enabled universally.
+  or unmapping system mappings. Software known to break with it
+  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+  and rr.
 
 When not to use mseal
 =====================
diff --git a/mm/mseal.c b/mm/mseal.c
index 7a8ac66dc215..271b44e628c5 100644
--- a/mm/mseal.c
+++ b/mm/mseal.c
@@ -7,6 +7,7 @@
  *  Author: Jeff Xu <jeffxu@chromium.org>
  */
 
+#include <linux/init.h>
 #include <linux/mempolicy.h>
 #include <linux/minmax.h>
 #include <linux/mman.h>
@@ -16,6 +17,17 @@
 #include <linux/sched.h>
 #include "internal.h"
 
+#ifdef CONFIG_MSEAL_SYSTEM_MAPPINGS
+bool mseal_system_mappings_disabled __ro_after_init;
+
+static int __init early_no_mseal_sys_mappings(char *buf)
+{
+	mseal_system_mappings_disabled = true;
+	return 0;
+}
+early_param("no_mseal_sys_mappings", early_no_mseal_sys_mappings);
+#endif
+
 static bool range_contains_unmapped(unsigned long start, unsigned long end)
 {
 	VMA_ITERATOR(vmi, current->mm, start);
diff --git a/mm/vma.h b/mm/vma.h
index f519d13e119b..82245fbdf250 100644
--- a/mm/vma.h
+++ b/mm/vma.h
@@ -799,9 +799,12 @@ static inline bool vma_is_sealed(struct vm_area_struct *vma)
 }
 #endif
 
+extern bool mseal_system_mappings_disabled;
+
 static inline bool mseal_system_mappings(void)
 {
-	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS);
+	return IS_ENABLED(CONFIG_MSEAL_SYSTEM_MAPPINGS) &&
+	       !mseal_system_mappings_disabled;
 }
 
 #if defined(CONFIG_STACK_GROWSUP)
diff --git a/security/Kconfig b/security/Kconfig
index a773985726a3..3af1b94665fb 100644
--- a/security/Kconfig
+++ b/security/Kconfig
@@ -53,7 +53,6 @@ config MSEAL_SYSTEM_MAPPINGS
 	bool "mseal system mappings"
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
-	depends on !CHECKPOINT_RESTORE
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
@@ -64,13 +63,18 @@ config MSEAL_SYSTEM_MAPPINGS
 	  No specific hardware features from the CPU are needed.
 
 	  WARNING: This feature breaks programs which rely on relocating
-	  or unmapping system mappings. Known broken software at the time
-	  of writing includes CHECKPOINT_RESTORE, UML, gVisor, rr. Therefore
-	  this config can't be enabled universally.
+	  or unmapping system mappings. Software known to break with it
+	  at the time of writing includes CHECKPOINT_RESTORE, UML, gVisor
+	  and rr.
+
+	  With this configuration option set, the feature can be disabled
+	  with the no_mseal_sys_mappings boot parameter.
 
 	  For complete descriptions of memory sealing, please see
 	  Documentation/userspace-api/mseal.rst
 
+	  If unsure, say N.
+
 config SECURITY
 	bool "Enable different security models"
 	depends on SYSFS
-- 
2.56.1

