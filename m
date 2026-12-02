Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202597;
	b=Oegs7ecoysfFPcRqlvg6hhHDixb7o53IVM9lsdFd4gNK4IBTQ2n6qNRqIGbWoz2DTYxN
	 o9Mqn0J+XGdXPeMBtVbaJgfzVdt/q0R+tcptK1HChs28vDpzbiuU3T8EEgD9tWQkLkBZ5
	 1bzi781XDQibuDVRKQ2PbatU7zCZGgoD2As6mKdTekqHI4oUOe6TNgJisfvNESiM6+t3e
	 cV+IgjqOBzaIvABBwRhw1BnBR1QjqU8q991nc1zaCYp73/5uXjPR3Jl2yIsHg1frTdgwm
	 uLozS3A+xIIxcjsSD4KB+bHcRH49juuBg1YOVSJHGUUiCHztm4TO42PEk/SCkt65Lqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202597;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:X-CID-META:
	 X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hI6XMw1rvir1SdfamyklBV3EmOY0xTPZqD7xqKN3aDM=;
	b=tWrXudnci3uZNr4EzBqiv11kPXEdsuE/Moq+acOhus925HA5XuPvFhEKYTaipGkzqSYZ
	 d+ksFvjP+GMh/z6DO8+uzTpk6Ez24ne4dld/Oont3csOdg18xr/MYLGazJCg0SNFBP+dh
	 kInIzPYfAB54LzbzXzp52cNvhWrwukHq3FrmvgLo2KZ9ZzXTNWLSzLhVE0vC3+v6vBnjK
	 O/u3MGC1nwm0CrkmZ8kSH07LmFFimnWu9B1wxHTxZxed8QHIRqkHsmtJ7EAJchaOo8q2h
	 iSr+m/iz2FSt2PsLgrrJ5rsiOxX7SwInsZG8HmruOxtLHIgoU4DCiLrZjHPufK9S6PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92193606A323;
	Wed,  2 Dec 2026 09:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92193606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1f02316eee3011f19a56ed5b684f684d-20261202
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:a6b5dbe9-b8dc-4ccd-a813-115672fdc177,IP:10,
	URL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:a6b5dbe9-b8dc-4ccd-a813-115672fdc177,IP:10,UR
	L:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:r
	elease,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:5f702cc07252cf0c43a4a515af586fa8,BulkI
	D:261202170951PBGOC1UT,BulkQuantity:0,SF:17|19|64|66|78|80|81|82|83|102|12
	7|153|841|850|865|898|915,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,D
	KR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1f02316eee3011f19a56ed5b684f684d-20261202
X-User: maguicai@kylinos.cn
Received: from localhost.localdomain [(106.47.122.227)] by mailgw.kylinos.cn
	(envelope-from <maguicai@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 73241452; Wed, 02 Dec 2026 17:09:47 +0800
From: Guicai Ma <maguicai@kylinos.cn>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] apparmor: don't take chroot root refs in d_namespace_path()
Date: Wed,  2 Dec 2026 17:09:44 +0800
Message-ID: <20261202090944.1097278-1-maguicai@kylinos.cn>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-apparmor-chroot-rel-v1-1-f075c3d7db40@gmail.com>
References: <20261201-apparmor-chroot-rel-v1-1-f075c3d7db40@gmail.com>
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

On Tue, Dec 01, 2026 at 03:27:26PM +0000, Arun Iyengar wrote:
>  	/* resolve paths relative to chroot?*/
>  	if (flags & PATH_CHROOT_REL) {
> +		struct fs_struct *fs = current->fs;
>  		struct path root;
> -		get_fs_root(current->fs, &root);
> +		unsigned int seq;
> +
> +		rcu_read_lock();
> +		do {
> +			seq = read_seqbegin(&fs->seq);
> +			root = fs->root;
> +		} while (read_seqretry(&fs->seq, seq));
>  		res = __d_path(path, &root, buf, buflen);
> -		path_put(&root);
> +		rcu_read_unlock();
>  	} else {

Checked the rest of unix_fs_perm() -> aa_path_perm() -> aa_audit_file()
with your unix peer checks patch applied as well, and I don't see any
other sleeping calls left under unix_state_lock().

Nit: security/apparmor/path.c only gets rcu_read_lock() transitively,
so adding <linux/rcupdate.h> would be nice if you respin.

Tested on v7.4-rc5 (arm64 KVM, KASAN + lockdep + DEBUG_ATOMIC_SLEEP +
PROVE_RCU + UBSAN) on top of that patch, using a chroot_relative
profile over AF_UNIX stream and dgram sockets with concurrent chroot()
churn. Without this patch I hit the dput() sleeping-in-atomic splat via
both apparmor_unix_stream_connect() and apparmor_unix_may_send(). With
it applied, both run clean.

Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
Tested-by: Guicai Ma <maguicai@kylinos.cn>
