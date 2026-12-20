Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=MPTav0ac3J1VWghd39D/LxHYYcP59K6DcKa+XfTRMddLseCB/ryRO1zL7eaAyqksNJpk
	 jZtQYyD2YgEH5BoCm5HPXbLVQLgalhjHiS8Sjz8DH9l4TVwFcEfp+ryxZ2RVd8TxuDSMG
	 WK9J1pVwLKjlF+HD3Bf5XaNtS5qhZQB/PUC5q5M6sF74zlkpnTCXA0/EDjnQTSNIGJABa
	 n/5FvtewZilCGoN/O/GAe65hgYzXLh3R4Yx/O0CzraoaSLt5kDmrjCPKi0ahAkLladhix
	 qDJahl3YkSlsF0CxzqqCsriaTZBeg9bzcmOE0fvBGjwV1F5WivszdA/OFDYiK4b/pvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=XXFCljH05t1SoK9JXvlD+VKrqE410swaSEXnet6dOVpXMwQ2uSV6sRNUzbbZv6LBKf63
	 vJWWSMtJoqbZQnFx+N1TXxkF0h0B8DX5KhZ84sY/acHIU+8f4Vb8WTbFBX07cFesF0gqQ
	 ySoAZa5JX+5xsGYshmSvtCd7Rrs3eLUyxx3qfYaIWoTz0hTG8A22Ux0BSdehVlVr9MZVG
	 OspIK0GlB8Q+hJ4zF+LtRkD9q3YGMM8f+/GQ92RJAxD6bB0MLHHLC4YdXgcaha+PjfcP/
	 Z6JenfzTXsLkh/CbbP6kMmQLrSAliVEB0STMmminsDHAZDmUU/zkktcrcWxP+NuzWig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BCA606A68B
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0BCA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1378868f8f.2
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=FqFfvFj6X6X01VfExPVqY6J/j7cqr5m+tAWFIHn6QoUDIrChA4IE0tYijkD4PLHU2x
         uutwIVZ15f2AWEOK+Jv/eXgqz0aNEHVgMaJKw9etrRkvcgaLD3rDORJpqvcAjTElpm8u
         Wp3PZT48RaJO2cARdJCXI1BTlOIzlqFFDPugAphsI+ORBHvM1EaoeGkbRCxNfn5Ychgd
         UwSX8LeU3QGbTiDZJAHOf84ypLnfbFVAbv25Hh+i/ALrAjzFWVJ2iCMfAm+MKATKWvkg
         SeK1GZ77rzqmZhf9OkhykoZli+jiMl//bDZZMEh/Y67sG53VLfBPxLXDWwii4K3XrYC1
         KVnw==
X-Forwarded-Encrypted: i=1; AL+hErEyLurr5zcR8PdeJYE7bh0BrDQnqY92QCmcYEWvsakmF5SOSOM5TqoiH7bj2+9r4sLA/ws3bdLkm4u3sBdXQ7Ql1FMzgR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsELysvV+iJxICyVjZkIGf+nkDJYnK9j4LZe9K3kWtDS4mZK3M
	VCVb9xRnOSerdEGThsV24SeKxxicXlsPNBK2bSOWrQbSwFpJjV7PmCjOfVoTI7Isi2I=
X-Gm-Gg: AZFdTZe9oW9WfscuFBBF2DKELGwlD8RA1JlQGUMRdNLzFlMMGfKr70EPf2rhxQlKqSu
	xSlFgmCjW91Np+xaRYnovDUhQOXTY8GLkqStybg3PWMjEKFrAGPYwZZCCP0LRMDnacYkaydOQ/t
	oVA+fSRenU08D9/xhs32586RkJDG/WbXo7osdJunVqcMqZoKdSq56o0Kbi11quJ3kBPwj56WI3i
	tS4wVITyhsmWNpICMi1LXsb7EsnOc6f0Xxby8UT+3oKyq72RQyBRQhIE7+FZiiHG47tLySsaqVn
	nGwPZlaeeaJvukfIfsyGgYygKxlYfpHjvA604chFJubB/9I4yhQcs8xL4kMEoCq6ZbQpOy23N+L
	d+zmkuZH1wwy1QyVpeVKPDDuq0mFfbSF0JtvXiswpDxUP22Rd3SljkBTWRyeRQuuHaEoFnZYJe5
	V6b8ilYLKK4pYgNeompKrKCNtuzFOgsJyuK85JrHo37ezK1EEZ9rgIVR3C7/510ZVMmu0NPn/DE
	fq0DJqNiejwl4JIqAuTZ2BHoHZKbNNF01keF8Y2KiQ0Yoa9r/+v1U/pznfJNnyH79PMISTWldbd
	qdP2JPZPjTnpcxCrOChRE13pS8bGsaYEpiAPbxAONhm+nG74q6ra98YA+ZAkGcXyo9BpmNKVAhZ
	d83WnDEcBwP7WbXbDKEal3ae9uNb1AYgO4JX+g45xb+kuioecZ1rZzCIp9o3qw4IPrylT604YZP
	0NX9/U+bfhFHuKc57yGyYLz29uZSAVw3R1dKLUCw3Hvh7Tcsvc57zge+DdCcjfhVKuyBwX/DKat
	LQEi/IxEw2Vq3bOS+jtiLLJeRamAPt32usSU4zny3U=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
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
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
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

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

