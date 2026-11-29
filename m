Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795969938;
	b=h2cRKNey6IGvUviBMRCGxL8Wp8ByPMcHbyKMwcolxFf8i7eDs+Abl9zHlyzkQ0+2KpA3
	 N/rp4qN9mVGoyG/2v6FamRqgvslYoNtPdJSBPevbWLjOMOhreMtvrzozCBCVmOSvEmt4j
	 3V+j44P7Piauzj5ph5OOCNPUNL5XX6OsOQaoVLo5oYHPb5SKKGwCrG7x1kzHqOO1BM9FD
	 KIG/XJduuYVeKSivcsqkGWVHeu/Wjmf/0ZrHHO77B/lS7iYjlGBP7I5o91PnTDLD+f6wi
	 7GafW+c5nhGpMt4Ln8Ycv0M9/DNOihV+YF1ffIyL4VXDyrxjF2DpF+vDUfZsKkTmFYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
	b=faDJ3g7QvfZb6Lvn6BTdJ4cllv73H+xZM4jRIhUD8uQeQWm6/sIbf50T9XqNLGpc2pdz
	 +S4OIK5wfoIG8/ZIV3TJ27ZNxvDBXtdqjmuI9jphvsXnWd5g2USJSx8V6KXAiPfGUugX/
	 HYWMaTz5h8VlQLHcpluUm+u2snuTfCK0dz40u9z3TkkyDqcxq/zsslHoxGei2hdwzJ7PK
	 VNR23vcHIqyjn/EyhVZbtzEck1/ayb8iiy+Gw5pMApaF7elYCrUGXsC3yeGsJi9LgPQVx
	 3KVuY5y9Rh9fp9jMUxOceUQS5UBlK3QZKjtZv5RQXBOddL/Z/PT31kIdzjLaUwB08mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mVpAidER;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5C0606A31C
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 16:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5C0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mVpAidER
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4bdbc87e007so259024fac.1
        for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 08:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795969937; cv=none;
        d=google.com; s=arc-20260327;
        b=OaCgsWme0KB4WUjNINdCEtEgQ0AHXqFnjptjakQaJvB60s8PPaoupvS6B76cE2/33n
         1oCkk9F0WIVdp3T+H3lXooLU58GxfJKq0ieKpxZchQ4/lvFxv5pxmSmWDzOH+wZwNpc8
         B/CTfjGR54kafAR5pjk4ujAqkkzc/1FDdJb3fFFhN0DqZGr2wwG2elykeYeOmAjzGWxG
         Ph+fgRFygbvM+hTiAHFlDMOSAlXkgyPnbeBm8YWHy2cAsKaqH+r/tWJi44JlLIvB0z1M
         X1TOqgnhJr4448laocQjvlD0lQTKz3u7hrEahU2vCYbIymfCP2xvCyrBo5Zx+sQk/wqi
         wQOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
        fh=nuONkLRPglD8YV0XS4JdCsdoTLvn8kYZX/3ohqIyLek=;
        b=A9F8HaErr+W0CHvL7ZCT3aCf2dNiKDDTPbV2jnnGzDWxDZoMIuMJM+wZgF19/Spvp/
         0lN57uersrGNHuc9QpbA6IR+2PfWOQ12xeAIjarZFcoS5qNpAAsxqF0ytBh0rKFqX6dC
         jHo1DLTu3lTIuGUiDf5y+PSQMh9uL1VPEP/psC4yMyWzvYhlw9ymaQD5RVCML8fGdeQ3
         IOzZFZ0n2xEMWPVAAYf+PVsyrMQWWbUSQANlp4BsTLj1PMBGyDS9Mmvj9+vepWGDppZO
         plaOi7i4jeHWXqajjlSKswfz25GHFeB5RvH7goP+IBwWrrKRwIJxfJKwTDRVdKe7qJKP
         I10w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1795969937; x=1796574737; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
        b=mVpAidERQtgKneHrJnLXb/F2G1+TCYtIIRCPusSZ+lHYT5QDrP9yS4Qbj7xFDX87iC
         Tk0lGqT4Pxfp3iTpkpFwSDwwzKNrPCB7jWfG9haP9REMsZnAZjPR4A+I0YgZAfmnxxpW
         lG5QGr7kC5rMWLv9I7KPZev202DvZnvlt22NxcsrGOAKtpyM6DTZRHceQ9ISJPgTK6hp
         fujvmeZZ9HeJqFpMndD9K649KZwqMALArjGJs0TM/yVGdwSpkdmLjMGmZ/5O36Oycc1y
         DkXJKLuqRosHJQHPN6u5sd4U5OxTrShgJVlskV5BhuieaWAWApIaJWNDlc376I8VCkdY
         E3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969937; x=1796574737;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
        b=EU7eF33rb3GP+odXS+SIzv4IcE0RHGM/CgJx9gtrOqRAL10UURGFvar+d3tC1jbOdg
         4/un9rPPlG7c7CBDEBRxY8+SeQHD09l8f1rsIjAXCAgkrsjwfjOy95HsEgfQlXhZ/ng9
         2Pzfid0RhvBOPAsqUZxVetmxohp9enZYlNfcrfmY4Pw6a9E23xt/ADJJcQUlnDWdN5R1
         D9OxwL8+Dy9DihQO3Iz1ibwMp3373ff5Z3I3BXiG0dN/Q5D6jIjeiAi+uVrG34jku5+M
         owk+4eTtG/tOQQPyQDEQBTPpXHwf4xI/vFxIoMwDsVMsTRANoT1qepnlElrUn+oUbwop
         Fa7A==
X-Forwarded-Encrypted: i=1; AL+hErFtqMNKKIhAg4CvtzySv10E3ACCfhTbtVd0npPv4Nv9cdV3n2wLOOWuISsTr0J1w49SQgjFR9YweJRK3FPt/lr+ZK2Gnvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9s6YEgjYA01eayaqGomZhM/vBXMhagDmbmXegkQPNYA79HpSbj
	8gzs9A+ZXT3RwnlxN7w3mibhI792jsF69ekRK90tBUFuUWYstqK55XcfgTHsAsKfGCUdZSOBTh/
	iVNiwmwSdFLOt5CMjg1hroEFXZYoXnEMft7mF8b03Fqk=
X-Gm-Gg: AZFdTZfFudpV0oi8l5uRIHs3VsN4UDzLBY6MJAieA+YjaqQ2QQ4Uoo+TWNhuA4sIFR9
	rvWKuLlF19Fxnyiy0JAYi9ZX+qNwo9JsK7DUIwmMWc3EQrjj4izD4w3iHPUs6qFIF6rFnZnWEtF
	UlhD3QnCq8VU2E6TQPwjLLKN1fD0PK1p0CytxPFPhp/X4wBpVgxg6mERcSW6mLXKQoccqDLM9Sk
	Lj+1/wBPScyg857BqRMKkOGrESfpZUI2ykFJlaqb8twa0AbauVqtsCU+4wa/JcZVHQtbpRZeOIl
	1ItHoPalg4cl62/5CiECHy9PZv8CLbAexQo+7Qy8WY+ADciTBsjqccctDqQ9/mHfCLBsGg/jtP7
	+hCg16ykgNGFe6OrxwSzxBvORGQ+R1S5da8/Bs2gbVIndEUY6IRBcfQ/Z
X-Received: by 2002:a05:6871:2cc:10b0:4a7:235d:b346 with SMTP id
 586e51a60fabf-4bc7beaf18bmr33537555fac.1.1795969937074; Sun, 29 Nov 2026
 08:32:17 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
In-Reply-To: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 29 Nov 2026 11:32:06 -0500
X-Gm-Features: Aa3M54rmXfWhRmvPMe0p7579nJMBancRpwRZszvnshQAlju5p5YSD4X_6i_Rb70
Message-ID: <CALgo1C9hz-qgT40vU04zDZ+F19wjVFycJqFghpsWLbA=bnQRaQ@mail.gmail.com>
Subject: Re: [PATCH -next] tomoyo: check file getattr permission in file_getattr()
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>, 
	Kentaro Takeda <takedakn@nttdata.co.jp>
Cc: Cai Xinchen <caixinchen1@huawei.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Christian Brauner <brauner@kernel.org>, 
	Andrey Albershteyn <aalbersh@redhat.com>, shaos <shawnq1@163.com>, 
	linux-security-module@vger.kernel.org, 
	"miklos@szeredi.hu" <miklos@szeredi.hu>, "amir73il@gmail.com" <amir73il@gmail.com>, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 10:23 AM Christopher Lusk <clusk@northecho.dev> wrote:
> Check "file getattr" in the path_file_getattr hook, as
> tomoyo_path_getattr() does for stat(). The FS_IOC_GETFLAGS and
> FS_IOC_FSGETXATTR ioctls reach the same hook, so they now need
> "file getattr" in addition to "file ioctl", as fstat() does.

"as fstat() does" is unclear: fstat() needs only "file getattr".

A second AI-assisted review found an overlayfs case that my notes
understate. Copy-up of a lower file with FS_SYNC_FL or FS_NOATIME_FL
reads the temporary upper file's attributes in ovl_copy_fileattr().
With this patch that read is checked against "file getattr" on the
work directory, which TOMOYO names relative to the upper filesystem.

On next-20261116 plus Cai's v4, with file::getattr enforcing and
"file getattr" allowed on the merged, lower and upper paths, an
O_WRONLY open of a lower-only file with chattr +S fails with EPERM:

  file getattr dev(7,0):/work/work/#18
  overlayfs: failed to retrieve upper fileattr (work/#18, err=-1)

Without the patch the open succeeds and the flag is copied up. A
lower file without flags is not affected. Same results in three fresh
VMs per kernel.

From the code (not tested): FS_IOC_SETFLAGS and FS_IOC_FSSETXATTR on
overlayfs and ecryptfs also gain a "file getattr" check on the backing
path. do_vfs_fileattr_set() reads the old attributes with
__vfs_fileattr_get(), but the stacked ->fileattr_get() calls
vfs_fileattr_get() on the backing path.

Tetsuo, should TOMOYO check these internal backing-path reads? If not,
the hook cannot tell them apart from file_getattr(2) by path, since
both pass file == NULL, so it would need a change on the overlayfs
side or in the hook arguments. I can send a v2 either way.

Thanks,
Christopher
