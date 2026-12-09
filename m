Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796774647;
	b=cMDxmB3gXOgpJGSOa2hJX7xC/KJCEoZ979vSb+0lMvxf48Tt3d0KkDkUxI6FZn5bLERn
	 8fysuiOvNdtee/0Yb9Rsayb4qowiROpI6wiQpr646Wll0es9r/p8bKPPxq9acjcxF16uz
	 hPkmhK9UzjuR0IlXdz9ERgskuJlvrIB3zKbEEXaNnSLYsbaS0mRPWyoaI9mC07oXGgTQd
	 s+Fu1j++Rcl68fiaF+tyIDxtQoOK8SOyCZxrgZB2tAJl/Z2T5SDAHxZdfzRau1253jyog
	 Gj+kHKVFpO6iHqQ+35oOWjP4xEsbXlmsRjOBPiLIFsX7rUjGTKK1gzwsiEQdUHz8rew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
	b=0/aBzg/Ao/sZZtYRKAnvSd/XGZDSNlkCgGBDP3f/VyKpZibCiRoOQT1gULFNgvhWtiIY
	 koOU5M19lWFSTYmNntKKCUOXMVElLPORRsxIt5yNl+JLTbPsVA4dDUQkRMcBzU6XcIkN5
	 g3pf1OtrYHAtUZqxzveOhtyMUGqX5cU1yY1S9T0PhfA/vNCnu6eqOfBO/F4r0ez6bPKj2
	 QXp/+r/JmMVAzR4dQ77IFVoyKtO/DUFrOBHimmgsOQ5NAtvakL5KrjSob9deFlbSs0Y11
	 zFTIo4Cac0BPPAC/TAJbnQOYotnpciI883VQ9JbAHOfEUKu3R8VEx7CBeqh8SYCnilQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=L+PVR4w4;
	arc=fail smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD9B606A32D
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 00:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=L+PVR4w4
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso289536b3a.2
        for <linux-security-module@vger.kernel.org>; Tue, 08 Dec 2026 16:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774646; cv=none;
        d=google.com; s=arc-20260327;
        b=VM+bFumLhsK0c/FbQpn/z0V+j9IpfByO/+D5autNf9L+w6Vlrx74ZWrJwdavRQv31O
         BUHsPjoAv8VH+AWKUGF6MVZbJdUONoOvwhJrTbvRGXHD05osd2DgsrntK6TysM5/VIV1
         ctYb4T6NuLcYfbbD56BuAZZ2KzY5bg016Cr9Uo8tD5m8r2QhMDlNPpKKM+0ByCWs4lvn
         9vOaclYr9MWYaU+aJDbGp7GxSrZn1RRbd+1W3eeqgyaElIj7Mh/rimu8mP+j2TLLwHd8
         DYs7BBYvv3GHi/eQ3Q+juaFIsWuvwOaW1JpTlMEp2x5KA5oVEbdK451N9gtX1VLPg1Vo
         AZ5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        fh=82e6JEvM79KuCNXpG+RsRggEbZk5WyG7E0yPBqyMfxw=;
        b=h79tervl1z7/w9QXJqSfRKsT6K/dNBPe4A2Y5jX5VivX/xczpOd5midrPnX/XOB2aG
         HgE/ALqGZPH7yOdcTdbSeRoryaNNtsVUa5P6X2jjS9XfSfNlssWnU7TZ7IDKQHESegvG
         IP7fjrnLzTW8zIlOiyCQb2CWi4Tsn65wDLhSMmbIO93bOXJ+cB0+CY36IH60UJiHWykY
         bRRGOjMKEOHY+x8Sh2PCYn55n5bjBs8S1GlzVHIN3cOjEvlx5uhx/oFQzdaQB+mpW2tH
         PMNoRQwNqVahuv/rGxdLarox6xlAP39m++9THyNewJPfnXvnmwyYAjSKdZa+iTnIGUiT
         w+8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796774646; x=1797379446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        b=L+PVR4w4ZsRUxy2Ph5xaanzy8XlVNwxBTtAWlpXuwpZc9eHkjQnKMwH+/TjaNkK8ZE
         4rvnCcOtIb1LSb3LrqXJDLejOj7JzDMcyiChA7WcKXe2sbOCnnIJTkO0O0UsT0sTTg8q
         O0zOEp5OxjAcTLfB5yXIHsApBBkMkIGfOEsLw7of0lBsRH/+GxFVHFjf/Ab8cCaMoTqr
         0T5pwbe4fXQXY9j7ApQ0ps69sn9EdkXW1XJOZ6ENVwdraOltwzTWu619nRjPolhhOeny
         UFUbz/fZ22qS1WzL75BfsMgLclbn8qdEUrl8/3zutlWrO7rFQ8c95H43sti6XaAuwfh1
         NgAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774646; x=1797379446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        b=tAImk6wCeEUddBCMPJ4lI7gEb26KVp7UvRxQ+IOw/J/hm4XTVU99NUmB5MX49Vluiu
         smtmOrj9/2WyySF1924VHBniKuJaqLx6C/4dvqCDhIOQDXuRm9PNWfx8KLJ857yNANmf
         zm5YOQnAoH2Rt97aWeTjeczB856nHf+DPB1feaMWwrwldTIxZSz/p02hgWOQJuIdkMFO
         RXyhyStgNNwsM0mbrzspBiveihA3guYwgLUxGlfJOWiBuiQ6WZMVjR8nsq/uu2e4/z4H
         zks8x+YekgL5TVzGC5sa1WnjuxJ4Dc2qy0tZAmuKAi8DUnb16knp9dwXnq9IC6FGmpj7
         PScw==
X-Forwarded-Encrypted: i=1; AL+hErF3h7UO1QH8h5Pze+nxSytV7yk8Wnxrkcb18x7UzBU9qfG7TNfX6XRGJBTkws9xk/xfYDeSCWrNg5lnWAu4VZUt6QHSuIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbQ8suK86F0X6B1UYNWW2YkUh9LEmokQ4yXf9Wlg4WuH/KxodP
	3vnUaHGNzeSzL9swv7D6vs+PFJ8PdUXBanmYgaPaioe7wh7QIYTqNEHINS1ilKKr9dl80JgBObm
	DW3Emb/+z6UyH3zkF90AO3UPkynLhR91GnKVkCUna
X-Gm-Gg: AZFdTZdZzudlv+zDprxyf1+rUoeTfASUZ4DcUusxVpDhg+eIo6EftWftqQ0qMLEhU6+
	blq0Oib6CW3cikWrmhd6nJJ38uC/aShk1t1NjZ7ioc5Fjkq34Hs6bFb1srrOyuJIElLRYU6jBcv
	hHzfk3ec4yxMe20+/D/g1W8OprSGs426Bv8ZtYSOHADKqcI4AC73wzJOc8/x9tpwkWGn3qNmrKl
	isObut61yjNXNrxpuCEaZSBxnrXriVNehE+SeKID7T6lrKkAgQOiXxtgmQZUK8Z10wCqz6cuVER
	d8jVQIdb20vouyZlJoTAxEmTekHE61ZqJIy+3Pd4rlUy46lm8E2xULISEZCs70ujL0TP9y4+u5d
	OpyF1Qh/gqk8xOF85bXoXO/2bCY9lgbQJI5LjksFdcQt2trOeiBzOtkXuHnppHV53j2AOHzRcSL
	wutFCCt/5OjLsgJw==
X-Received: by 2002:a17:90b:6cf:b0:3ab:be66:ddbe with SMTP id
 98e67ed59e1d1-3b86f5050d7mr1251418a91.28.1796774646093; Tue, 08 Dec 2026
 16:04:06 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <481c20b898f003247763475ef417c321@paul-moore.com> <20261121100832.499-1-drifabdelmalekmohamedsaid@gmail.com>
In-Reply-To: <20261121100832.499-1-drifabdelmalekmohamedsaid@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 19:03:54 -0500
X-Gm-Features: Aa3M54oyTigGPqYqGkAvZQs9w7bWETqnj7zAD24luJSJ8XQOgjpzimzKh-7eP7M
Message-ID: <CAHC9VhQJKMfiy6FnFqqviHGcukAguqTW7aytJYk_nuesHZpTYQ@mail.gmail.com>
Subject: Re: [PATCH v2] lsm: don't call d_path() when current->fs is NULL
To: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: jmorris@namei.org, serge@hallyn.com, linux-security-module@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 5:08=E2=80=AFAM Drif Abdelmalek Mohamed Said
<drifabdelmalekmohamedsaid@gmail.com> wrote:
>
> Hello Paul,
> Thanks for the reply,
>
> >  static void audit_log_lsm_path(ab, inode, path)
> >  {
> >    if (current->fs)
> >      audit_log_d_path(...);
> >    else if (inode)
> >      audit_log_lsm_inode(ab, inode)
> >    else
> >      audit_log_format(ab, " path=3D?");
> >  }
>
> I got your intention in your v1's reply, but i think that changes the cur=
rent behaviour,
> if current->fs is not NULL, then this would only log path, without inode,=
 whereas current
> code for example here:
>
> case LSM_AUDIT_DATA_PATH: {
>         struct inode *inode;
>
>         audit_log_d_path(ab, " path=3D", &a->u.path);
>
>         inode =3D d_backing_inode(a->u.path.dentry);
>         if (inode) {
>                 audit_log_format(ab, " dev=3D");
>                 audit_log_untrustedstring(ab, inode->i_sb->s_id);
>                 audit_log_format(ab, " ino=3D%llu", inode->i_ino);
>         }
>         break;
> }
>
> if path is logged, and most probably also inode, and your suggested chang=
e only logs one of them,
> Is that intentional, or am i not getting something right?

Nope, you got it right, I got it wrong, my apologies for the noise :)

I just merged your v2 patch into lsm/stable-7.4 and I'll send that up
to Linus after it has had some time in linux-next.  Thanks!

--=20
paul-moore.com
