Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138864;
	b=XflXfp3CK2bW+Lntf55iAtNtGZrpp1HVPFRvar57TeFn7jYHeJry4dnbWvQPQyNfF4RH
	 o5tz3YiJhFhvZ2dx/bs+XxGJ39V4jykxz/tiFeoNij062zcZmimRj0Wax9qUR6xk58LYe
	 EjD2BoOQP0s0eTRKImGu9dl2BL4QLYgxr8iVcJ1fMGoE7Bgdd/ZUdwCkZNQuK8IGpf11o
	 a0ok3ZpR7nZHUNQWtgbRaO0+H+usT+8NIv9maElNaHCsto+05mmh3BURCXK4Pu3XMHVX8
	 Y8ee8aU523/nc57jmcTTEo1kY3LhVNyMRXsnwuzLpLnM70rCtwUevuAGfcDzz20yJxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138864;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4jn66s82UXAwWvkwq6gbcX1WiOTN+unQFxTgfRGZ8ZA=;
	b=05K8xamS1vY4zzCFpbbKFxoPlNerXuCZLkqEdtjf7k/KAME7ZTTqFCIuBOTl8S7oZdpr
	 6lvEr4tpLpuwxOf9tAXdggxVzuymAMMv8FcZy76fD0ug/lUQ+NmE41WBOZNIsRpOP6aSM
	 7aV9SiBF0SmxoVV4M78n2oC9TP92Yj2xQGeoPgiupcrtv4OKLzqvS+FLawj7HUExtVqcf
	 Qc57BHfwqsN0b1tBCVx/6tHE6PTj/Xd0C8kJ4+ttAz0S2m+D9laKFzWdRswTXNzKN94Wv
	 02tpf26zkuJNz3WN14LF4pCMJR5pf+CHkKpWikalS0Cx/Azzx4oEyTfA6lLlKcdjv7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZpSX9HA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66CE606A31A;
	Tue,  1 Dec 2026 15:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZpSX9HA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138863;
	b=ZsrEyYmsp+ae8AsGlVX4KlZguZSkySW1oCzvypVlMpIy4gqaqqvnI5rKDmVXJwQcb5qH
	 4HFavRS20kjKwVFaoWpDHavye3uNPzknuCTH2vRWaXlSV64SneolFrdVix1ur5JyQOtrB
	 yg/np6Vy0rK3rJt4TLGpz04oFB1IU0yNDlDHtJ5x+vRhwgWiiywGmVad7dcOSYsx8Tp0/
	 E98qb6uKQwMLkovRztNPTLT6cCXZbh96MbqywV9oZWoNEeGe3ioH+ulbTpuSbXxKXk5Lx
	 q9cNPECK9g2AQuKfxUrdIze0jubG7TX5VhcWUA+c9/7GsM4vfxNapI2Iw3N3/pgYRDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138863;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4jn66s82UXAwWvkwq6gbcX1WiOTN+unQFxTgfRGZ8ZA=;
	b=xQ0XLG3Bg0amQXJDfEoCNMRoC8LM6C67kozAioM4rHiSqEmtVpWp4M1q1UzRxI8Hnm4x
	 DTu0OBr8noruRGygE6hzZ3QUrb/88AU1f1ElrkTGWJtS+XXpyURnkvEZBH1fr2aU++Tgc
	 8byn7goaqnpQaz8fBWoWqGvNgg+2MePFC8q6GeDtTYZeB38rL1xcwqO41TdJ16hZrXDQR
	 3XMRd0j9UOpvmj9eR3M3/Tn/RFCNg1U7F/7NkynpzAarp1lwCxtrrd+63p/X/HK1/sLM3
	 LIWbmB5QzykxPaWKJllt+sy0EBMX5KMClHegLn68jxNNgnPGFFRHp8D6MaKL1diGRGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F20601F00926;
	Tue,  1 Dec 2026 15:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138863;
	bh=4jn66s82UXAwWvkwq6gbcX1WiOTN+unQFxTgfRGZ8ZA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dZpSX9HAHF0boTiq4NMIAgvHkAsnTje6jOVFa/He4XeHiaAg5mz/0576/U9It/jyL
	 GldK2x0tLqELfNnV0J8UVS09Y6z30yioknJyVu6272japaFwu909f3gacwoWPETdv/
	 QZMDwvIf79YWrKEMICNYWlASdny4PXQ/u8hfgNiyvAoLnF0YpKjN6fW25MPmXy2sOk
	 cKtc7cybJ/w90Ye6RimNWhkCtA7SzN0CPoOPRRIHOQo8EehsYtzDrlYoa8vEfzNpQo
	 KwQOlOkC41eimCiDhiZwavBWLmeNT3UyL3mhhs7ARSG1FX1hWbDkdAoaOf/v4RwbDW
	 Gg0oHnq7oSqJw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A7B04EE53;
	Tue,  1 Dec 2026 15:27:26 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:27:26 +0000
Subject: [PATCH] apparmor: don't take chroot root refs in
 d_namespace_path()
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-apparmor-chroot-rel-v1-1-f075c3d7db40@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1IIlr0KuIixolOaU2Y2CKId
 zety7f4/4BEwpSgKw4Q+nLisGbosgC32HUm5CkbjDKNNkqjjdHKOwi6RULYUOiFTVW13rtH3ao
 achmFPO//az/cTp/xSW77reA8L56WaaZ3AAAA
X-Change-ID: 20261201-apparmor-chroot-rel-6339ffc75905
To: John Johansen <john.johansen@canonical.com>, 
 Georgia Garcia <georgia.garcia@canonical.com>, 
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
 "Serge E. Hallyn" <serge@hallyn.com>
Cc: apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138846; l=2003;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=QrE/SxBFhaZ9dUriojXAPE8uZiHizIkgUs+ONNvWYL4=;
 b=WUIoKzOKrfbI2LcUZUvMBjuzUgoFXmscH5L9uQ2+ZKsv4gNB1lehXDjphO1da0p+U6mo/O4to
 Dv+A5PKoqbMAAeburR5sA28HCiYiuqOyDwSj87lG/uAtS167DzKqFaa
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The unix peer checks call aa_path_perm() under unix_state_lock().
For a chroot_relative profile, d_namespace_path() then does
get_fs_root() and path_put(), and dput() may sleep.

Snapshot the root under RCU and fs->seq, as d_path() does.
__d_path() only compares against the root.

Fixes: c05e705812d1 ("apparmor: add fine grained af_unix mediation")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Tested on an Orange Pi 5 with a 7.3-based tree (KASAN + lockdep), a
chroot_relative profile and an AF_UNIX stress, on top of [1]:
133 "sleeping function called from invalid context" (dput) splats
without this patch, 0 with it on two boots. 7.4-rc1 base build only.
Independent of [1], which fixes the buffer allocation on the same path.
Claude (AI) helped write this patch; I reviewed and tested it.

[1] https://lore.kernel.org/r/20261121-apparmor-unix-peer-v1-1-99dd1cdb1e27@gmail.com
---
 security/apparmor/path.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/security/apparmor/path.c b/security/apparmor/path.c
index 2494e8101538..dfc782937e49 100644
--- a/security/apparmor/path.c
+++ b/security/apparmor/path.c
@@ -117,10 +117,17 @@ static int d_namespace_path(const struct path *path, char *buf, char **name,
 
 	/* resolve paths relative to chroot?*/
 	if (flags & PATH_CHROOT_REL) {
+		struct fs_struct *fs = current->fs;
 		struct path root;
-		get_fs_root(current->fs, &root);
+		unsigned int seq;
+
+		rcu_read_lock();
+		do {
+			seq = read_seqbegin(&fs->seq);
+			root = fs->root;
+		} while (read_seqretry(&fs->seq, seq));
 		res = __d_path(path, &root, buf, buflen);
-		path_put(&root);
+		rcu_read_unlock();
 	} else {
 		res = d_absolute_path(path, buf, buflen);
 		if (!our_mnt(path->mnt))

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261201-apparmor-chroot-rel-6339ffc75905

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


