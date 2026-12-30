Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635635;
	b=MdRJIfIu90RHAxtkVWZyzl8CmFxJvr8dPm5E9Ifpsbk9gCEMQGFiHV2L4J7BDMKTI5ON
	 AT+8xofFiZ/Q++o0RCYJB0+A4RFA8h9Dzq9Ax8jKatceZ4PCx6MuKXdElOq/2kbew9i8c
	 nGbLUCnsgTZbZqrN5tv15DTnDHiSIUd0hXO6IHP4hRhwbHz3RxXYz7wdW0lOZ4HvygOZS
	 e8MiDvQqcbSVMbDT7A1Fm3UxIB3ZIVuqrz+3HPaewmpmn4cJqyZWywAeUG3ZJMu3IJxXd
	 f7b+Aofv52Js8Ryt6w1I19feWmdZnE1tRFyXZeuiUB5EW9obXP2yvMF8WA46sAXvwkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
	b=vm1eiAORSsgPJ4u5/C4eJJ/3bldkCq9D3qFjF6cOt4YC8oD0HweGaFW8Wr3e+24eL7et
	 QQ6pAz+dAMd0xJVLZ1OVIEK2ehkHVoJdH9QnYgSaMOPYpn7nBDRNbCOR7ps4wMKS5m7y8
	 TSxsJRz8D6t04NrWS7IvLSzsvQGH8RoCt3N6C5RjppJdCzz7puA88tnOU4cA6/cnPmTwG
	 bqh9Fjc0k8SEfqVP3nLDwzp1MReMdQUFVlRZ+jpu54yxDXtCYYoPffiZhed5XxbJG0J7P
	 4gaX26ZQvnT47UdCIcVlJkGoOLXiDTGeUKPK6YQRQbo266Lwl1VpS/vL7t5X+u9wCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN9tmSHO;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085A8606A692
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085A8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AN9tmSHO
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86667bee4d4so4010039a34.2
        for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635634; x=1799240434; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=AN9tmSHOGDVGs+/bzBOsvBbZ9GxO2l53aRffGdfUfEbt78uE3nNbMdAsngbJu2Oi6n
         XOqbsGnWWGiZyWwI850oKEvafUggzdU+OAlXmYSh1Q4TNSuFLC61/4aSIVhyUYGartvN
         xEUyRrfE4sXqHuhq7mz0cyqdwMILOviGre7ZxwJvQvwvUcB55wkktm2FKHVraUX3evX+
         g8btmiIgrmM5ITTyshRkwQg4Lhkavwaoed45LwQOtqjwtWw/wh0NpVEl2ARhvlXe799l
         9uuJOwmRQiQDe/VGGr+FycKU8Q+HZ76QLxbwAgxzELcR8b+HtWDHGkM2179R8VqUibVE
         KKQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635634; x=1799240434;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TaHRHPl/GScbBlaQAtw09BtMNfbyixkxqPQeNA8jrmw=;
        b=U+ymcIlBfDlX1bBpkVvLNx6M6sssPs4dPx7vwqL7bjWy2QYf5eiZ6eZMR0EgboNv+u
         AKzX0gobheot1ty7O/6kQFv7/CVOpnyyK6m0suVqT4UwqNKHBdbIMcgUFJ+xodGVdDzg
         oSCx2Tvx5HczmECZ/kUdLPOrSODshdkFS6KOAG4vnC+dmNR91V0gKV+o6Pk8cS0eTbjc
         ExwIpIqZBYVW7Nz0b3ijZ1M4hOgUb3upzxOaDKzuQqJnF7vw3y46zjz6plsg+ZwIrFWz
         q2CKDiINH5ZV4JZIvA0IephnQXMqTzN0UemLSVrHZ07c7+USceUQTaRIwj1UFJVBOGGM
         Jrkg==
X-Forwarded-Encrypted: i=1; AL+hErHbH9x2Y1r9POxuuf1InqEZEeSRDclPsukmecgXPOs9V+84Oge6xfagaWzsh4OcXh+wDUfOA/N1ztTzQ41nrExsG61EWMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxXKTX0xNMYh0JMth43CbMMdbCpGqP6PhFak8ezJGzDDGtNubx
	oIhoH5BZUC9umlmNRVTyJERcqpkEH89cC85KuKcAjT07OJv8vbs2cl8N
X-Gm-Gg: AZFdTZdJD+0ElkjtTMhAr2YFzEyEm0C4A7MYgcl4t25viV+M2i1CxWgUmo2pIXKf1Av
	ppBUkZ5Fyf+fw/xw+1cmM1dnRmdLSkz78/fuJarIzat/+3BOButRd/rPD0m/ImyJFDIc3aZNxqV
	GKMVtHk2PthqariQAmNzdivxxcYE5SpWbTsxZ6+Z5bgSYDtmTfuubMBc9VSTFCPqEHUNFx4Idsw
	TRUPMu7LB9YMEnypwdI93Cbfyc64eVI+HBVKMC5WlKX4P+xcE1hvYEOhe8QooKUPKvoOlY3KajN
	OtNp49WYpE4FvvjOPDHk3+MK0tUgyhh+w6dtomcBlohPSJ1FGRcnjCvebujxcJvhHNjsvd5kH0b
	6UtUxSbypE1sUZ+luIS2wdzTZIdFoUxBXuIww+k4DCuWX77hAY/jRN7hzAcT94trQZtnwbecVR6
	n9hFTukSBJkyqvAQ65P3TWiqnPGcrchiukSNFWxf2h9F8/FXKgKiROUqrqgusIE4ywbJ7zUqgow
	+lj0IVSWUSmGr8MIKBEZXl0+fLtJmHoLA6W1ezzG4KVQx7X+GVnDIkdYBqSLU3VXO7OSyY5p/44
	SqGyhUaDdszOgEL6CbhaWjlBDXPk0F0hmhNKWkAtat8eEFfFUBROW5xUmHG1ppw/cLX2ij0W9hw
	L01YoJOkjS9oXTBdDDA==
X-Received: by 2002:a05:6808:2203:b0:580:45c3:124 with SMTP id 5614622812f47-5899b590af7mr23432077b6e.5.1798635633794;
        Wed, 30 Dec 2026 05:00:33 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm20389228b6e.16.2026.12.30.05.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:00:32 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: =?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v2 2/2] apparmor: don't check setfcap when creating a nested user namespace
Date: Wed, 30 Dec 2026 07:00:25 -0600
Message-ID: <20261230130025.11225-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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

Commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for
mapping uid 0") also breaks AppArmor profiles that allow userns and
sys_admin, but not setfcap.

One of them is glycin.bwrap, which AppArmor ships for the bubblewrap
sandbox that GTK loads images in.  bwrap can't map uid 0 in its second
user namespace anymore, so loading an image fails, and nothing is logged
because the check isn't audited.

Skip it if the parent isn't the initial user namespace, like in SELinux.

Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2: Only skip the check if the parent isn't init_user_ns, see patch 1.
    
    Tested in a VM by loading an SVG with glycin 2.2.6 under the unmodified
    glycin.bwrap profile from AppArmor 5.0.2: it fails before and works after.
    I used bubblewrap 0.11.2 for this, because the profile doesn't allow
    0.13.1 to create /proc, with or without this patch.
    
    Root with a profile that allows userns but not setfcap can't map uid 0,
    like before this patch. With v1 it could.
    
    An LLM was used to help with this patch.

 security/apparmor/lsm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index c5dab791b1a2..3567856e4a92 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -202,6 +202,10 @@ static int apparmor_capable(const struct cred *cred, struct user_namespace *ns,
 	struct aa_label *label;
 	int error = 0;
 
+	/* Profiles that allow creating user namespaces may lack setfcap. */
+	if ((opts & CAP_OPT_USERNS_CREATE) && ns != &init_user_ns)
+		return 0;
+
 	label = aa_get_newest_cred_label(cred);
 	if (!unconfined(label))
 		error = aa_capable(cred, label, cap, opts);
-- 
2.56.1

