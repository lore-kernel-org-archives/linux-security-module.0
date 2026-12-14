Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254389;
	b=EnTspuoUU7wk8H6V4oFxvDjY95W/LCJ362vqt2CbTh91zfAvcNFDxi/zuh+vdkT3SDFv
	 LCqm3s85x7UiJC/ZrXSSRAWyyXiF1zIdB0M9/Tt6MrW3Ts5lu5auvQt2axQlEprI+ccuj
	 /2ZUNyMXxeJxeQR7Z5gNAOocrwveoeQHZBaAnRqyUWBG2AVldutgdsytFmZZkFoF655Px
	 IX7oatMKPWbpxv3U7eG4cFeZygdjegjPYl93sH2VHWv3rqYd09zAcLWv3sWrrxaA1goEr
	 BytQAh3Ll3+dhqBg23yyOTB8RDPL+82/siSfTsS998FZI6Fv/zOi+3O5H5JYHOGbgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254389;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=XzA6QaCQ455wR6hzXvg6ofxDxo0vQuFYoiWqumsTSYA=;
	b=CU7xmVEgwqITQ3KC2EluHm8oLAT7dA8f2Mh1VJ0r337bPVZcFyfDAx6cpn+y98DLyuol
	 LXQ/mfDB8cCYIDwVWmaTz3r/fLSM1aZNEM03Dy4gI0hUVMNG6qxak1lArQ4iaGKPIWdVl
	 MKFI5qfxpM085YggiT0AVIv6Td62XGAepMvoCYQRN4l5y//uuXHSAxTlobA3OGT3EAYVa
	 OPhNZig08ezSynuqSJygRrZMPNEYe6jRUL7hGJY2F4ut+IYAIDCStr/OtVg6pCMr647uR
	 m/mj5D5NQ6wVL7HYJxKZHXgjlnh9puV0S3qpA2lQ8F+lFn339OBDNYegedwDk1kyf7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A729606A338
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 13:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A729606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BEDJ4F8033700;
	Mon, 14 Dec 2026 22:19:04 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BEDJ3b4033696
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Mon, 14 Dec 2026 22:19:03 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <e562490d-8df4-4835-b51d-cfbe20d7ff0c@I-love.SAKURA.ne.jp>
Date: Mon, 14 Dec 2026 22:18:59 +0900
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tomoyo: check execute policy for AT_EXECVE_CHECK
To: Shawn Shao <shawnq1@163.com>
Cc: paul@paul-moore.com, jmorris@namei.org, serge@hallyn.com,
        linux-security-module@vger.kernel.org, takedakn@nttdata.co.jp
References: <20261213170421.632134-1-shawnq1@163.com>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <20261213170421.632134-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav414.rs.sakura.ne.jp

Thank you for reporting. But I'm not convinced that this is a TOMOYO's problem.

I ran a test program shown below (without TOMOYO). It seems to me that
AT_EXECVE_CHECK checks only whether the file exists and is executable.
In other words, a successful execveat() with AT_EXECVE_CHECK flag does not
indicate that the execve() request will succeed if called without
AT_EXECVE_CHECK flag.

If AT_EXECVE_CHECK flag is intended to indicate whether execve() request
without AT_EXECVE_CHECK flag will succeed (passes all checks including LSM
decisions), bprm->is_check should be evaluated immediately before the point
of no return.

----------------------------------------
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#define __NR_execveat 322
#define AT_EXECVE_CHECK 0x10000
extern char *environ[];

static void test(const char *cmd)
{
        char *const argv[] = { (char *) "/tmp/test.sh", NULL };
        int ret;

        system(cmd);
        errno = 0;
        ret = syscall(__NR_execveat, AT_FDCWD, argv[0], argv, environ, AT_EXECVE_CHECK);
        printf("ret: %d errno: %d cmd: %s\n", ret, errno, cmd);
}

int main(int argc, char *argv[])
{
        test("rm -f /tmp/test.sh");
        test(": > /tmp/test.sh");
        test("chmod 755 /tmp/test.sh");
        test("echo '#!/does/not/exist' > /tmp/test.sh");
        test("echo '#!/bin/sh' > /tmp/test.sh");
        return 0;
}
----------------------------------------

----------------------------------------
ret: -1 errno: 2 cmd: rm -f /tmp/test.sh
ret: -1 errno: 13 cmd: : > /tmp/test.sh
ret: 0 errno: 0 cmd: chmod 755 /tmp/test.sh
ret: 0 errno: 0 cmd: echo '#!/does/not/exist' > /tmp/test.sh
ret: 0 errno: 0 cmd: echo '#!/bin/sh' > /tmp/test.sh
----------------------------------------

On 2026/12/14 2:04, Shawn Shao wrote:
> TOMOYO checks file execute permission in bprm_check_security(), but the
> AT_EXECVE_CHECK path returns after bprm_creds_for_exec() and never calls
> bprm_check_security(). As a result, TOMOYO's execute policy is not applied
> to check-only requests.
> 
> Evaluate TOMOYO's existing domain and execute checks from
> bprm_creds_for_exec() for check-only requests. Do not commit a calculated
> domain transition to the current task for a request that only checks
> executability.
> 
> Fixes: a5874fde3c08 ("exec: Add a new AT_EXECVE_CHECK flag to execveat(2)")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
