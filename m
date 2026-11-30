Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068474;
	b=1vdf4+dfc/5J8Ib8XvY4RZDw37J27I8bNxWvFWHvLXxz1dwuXaKrmFABN8eIzXwNZio8
	 1NxPlVlTb0Tkr8QVDt6pqx8Wt5yILsBvGD8iIKxz3wvT0+XTF3KpHIuFkbNOja+0Cu0iV
	 lDOkKpTd9gidib2c+iX4+QH6lVtyfa40eduB8dizjp+OdbgbQI5i5IUWFAWZ548w3Yd6L
	 ceWF9plWkjwhzDCRkkmObVfwJMpogjDcFZkWt9j50BiqyF7q4LtRyd8WBYI+y5d2pzKYv
	 OAWFQFtVJ1ch/0NZ2qaysTmS0op8up6EjYUNhXUZ5BCAZ4FHnJVXFTWuQG2lBfeJeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068474;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=8Yc+OaT3xURvfqcT0dnH2CWKaumt5jN/INXMkr0X248=;
	b=zCuWLNTQN8+jO+VbeAOqmEAIPq/U3SpApZxSE3EbyFLzIYs/COMbEczx1Eq3T3gBKWMJ
	 dTY2YTF9vXsskyZzK9u7Sn1RTzxxy+DwLzSBmvaa0MAdAywRobqhXQ1yNBTU3+3ck4LEt
	 ayZfkTawY3vFNWnuI9x+q2FjlizL68FhcLQkP8cUdr3ArczDfwpcuPbY32ga2/rHXUbbs
	 FkQH7HDmuxCn6LXAwQkwVewJCakolPNgUTpXiMl8Iy1Xn1x3sra1DnFbwVuEqDLZIBIw1
	 mCTGAPsmBmMg+7jBH3WeWtLscfueSCCxLGEBNdlIvhTfV6OlfOLTB8jZ5BiIuRPiNoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BhleCZ0G;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28A26606A327
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 19:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28A26606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=BhleCZ0G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796068469; bh=8Yc+OaT3xURvfqcT0dnH2CWKaumt5jN/INXMkr0X248=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BhleCZ0Gk4sD7+87si5XjTeSL4Lqz6JkVstrjBCn3FfGkqZEhzBE9BIsb2417KgEs
	 2coobK4liAlcAmuPEfc3LCT40mXP6klnzWCzEcmG1pZHmsDD8PEqr07PrCPnEQ1Quf
	 D8NDRQAIqu6ROsP3cyIdpXEkPKvwL/G4mxQrLpRg=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D991AE3E; Tue, 01 Dec 2026 03:54:25 +0800
X-QQ-mid: xmsmtpt1796068465t2rosd460
Message-ID: <tencent_C2A9B2AC5EBC880E725B97CC890350E39705@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+BhMxGTE1w+V/aqsVglqX0RNZKV/UUiXS4e3M6ovayAAd08tfsa
	 OiAdxXeV/cs7bGpKcRMaxLJNRKfQF25Nfh2QFuWLt8OM68/ecDE9oM2+pBcMIw/4yKJMH/oqe4aO
	 c60bEreDkNrXxmoPXKD57vesJJMZrM/rW3C0VV1x1O8MDPC4qd8BXUNqFrJdN3vb62QSedtOKs+2
	 aRBeBRXIUfQzdsDqSlTW5fUknWO1KbmDsaFLDHoFOytKLY6vPGyL5s+cUkjwQaHtTLKpqGJDfNDC
	 cT1ujxQzHSm5ssdlKi0WMwwOzhIONssn066KW/GVF9TBbBAJSEHjJ5ppZ98HTioAd1lwLBQ5sqxw
	 r9NYFN3pbzqQ+prH6sFNvYmzhJBFjeg6yXI3YhhwPjTcNbBlyPWJO8883pflNtf3hQss8Kih9/L2
	 Luphyzlfkg5oeknTzcmMKnsv4aWLBoKTIDxCYWYge3uT0Fm506I42GWNvURL8fZrzk3qeMIy8SGE
	 hS8ITGGNGFBKe4PcsCKr89K4ZR3jkaP306r0dQqrm57EFXd1927yVbvBTZtBpjgr20dYCVt9SYDE
	 VUo3nrI3mV9NU5egMFDZlxgHeXiHYzLL+y5G1TGECoq5k+y+NSeLz6NG7H7JwB6cZvFsSctUjH5N
	 QFs3lBMriJKl4SNa5hQd7He3uEo22p6uTrnnSsigPY3YdjqNpYvDU6McRtLG1nX9hgdvHlmFMeEb
	 9Bd2syuqTgSLi6naODTijlJuz9LtXV1RvSHZ5ur/ypalYUi572KKReaNsmACX58MAXc+3oP9y6Kl
	 lMq9MErmf6xDUuRSX4VW9RnitlB7PeguTuvmKpXonMyogW1ZY6hbsU/5RIvjuxdk5l88cmko9PaC
	 JC+YeuWb6Zado/AaNvW0+HfE8NgHFpIMS5pHS+ecaAgBU8uOzNT2F/iQWghXScV2GEkyS1ClNgrQ
	 ITXfIYO535KAIQsLQ4LL7XvH7yWtLN4XelH9veyKLqpJJ7t2eEHb6RsznYCfrzch7kHy0fO8d5yc
	 LP4x7vXDP66J6xIpQ//2qUfL5luL8qtvulxj44rQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Date: Mon, 30 Nov 2026 19:54:25 +0000
X-OQ-MSGID: <179606846589.2563946.2972346807736765524@qq.com>
From: Jiawen Liu <1298662399@qq.com>
To: Jernej =?utf-8?q?=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/sun4i: layer: stop frontend programming after resume failure
In-Reply-To: <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
References: <fe6c5928c90337afceaa.1.20261129142251759663@1298662399.qq.com> <tencent_116B9511F5BF45E29044BA914EFC8068BF08@qq.com> <S2Q0E1SGRoeWU9AbICSpyA@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Jernej,

Thanks for catching the stale framebuffer case. I'll disable the layer
before returning from the failed frontend init and use
dev_err_ratelimited() so repeated atomic updates don't flood the log.

I'll also correct the commit message. The put on disable doesn't balance
a get on every update. The existing PM refcount issue deserves a
separate fix.

Thanks for the Reviewed-by on 1/2. I'll keep that patch unchanged and
carry your tag. I'll send v2 as one thread with a cover letter.

Thanks,
Jiawen

