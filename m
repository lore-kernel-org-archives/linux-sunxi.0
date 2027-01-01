Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764677;
	b=nHBNaP4YN3tHrTXWRw8y5SjfQlrddqHHINfNKsJjNka3Eo0aeU4kFsKPzzIbxgVcUwVB
	 rkyyjFfbJyXgwdv4xVI6m/MuMLyBFUSLYH8vG2UsquvwZ9+KSxwpMa1hPl0z9gxVl02Xp
	 zoNOtnJAib0rpH5yW36RfOJ7aSkygJl+kk9IjFk6ZIeLfvICPHKE+qO0+Clpm5CCr3t/p
	 /Q/ivncKmYCypUCwiVH4whfBY0A4EeZHb+7yWG3NruNt0eyQzfk00ITEthX8ERFavz/GR
	 P7+CjukGx3uY5vuZp8g2viwiznHPVQO4EbpQDDqAXiXDQY8KWPveYCCa383Vi/0JsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764677;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=lRwlYCy9iZfAaH8PqJ+MOoGHI/XZaSUlFO3I8hG2QFs=;
	b=YL+fntxM9nMOYQDkkhPdmMrLtG0p/qxfulDV701bRvDfbdiqcYSs4zfZCKrsskW4z3Xq
	 ZPmiJQV/uC6E7Lypv4Ut+t95XVFPdthJWo9X3K++yRu6j4SkLvDb0JdgVz5VpPw5ll4pD
	 XikhRFUN5K3TMdx1+WESjx+QuxO8/vY9ApHczsBrm/zab0Jb6SBIYRWGp6SwLWjQqRLdy
	 6SKalFrn5kGrG1nTSv4lARfAEZboCyl84ErZ15b4Wd/dxJ8gLL/FYQwxNTfTAMvTG6t/g
	 tbjD2tvrAW+yKE3FvtA6Z9CKwcgu1GNudWY62/308iW3FYpy2bhDRZ6vNlHIckqO6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AQDN2+2+;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C798B606A687
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 00:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C798B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AQDN2+2+
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 56AF3177FA5;
	Fri, 01 Jan 2027 01:51:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798764668; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=lRwlYCy9iZfAaH8PqJ+MOoGHI/XZaSUlFO3I8hG2QFs=;
	b=AQDN2+2+b+7TS+cv0VfHw5kv4RA8uFvYVYTp4/Pi4cVP2Ynef0hs+IvIJhKQo6l1Qwv3s1
	m1Bd/1hrUs1Ob7b4ytcmA4kXaaLN4M5+wZc+u3+JRvIoBO/A/QVmvkSG8d3dSnQcPVAL0P
	IsJ7GaHiomVc8zgQt9buoyHvzfdiorbqG+DYehRba2N2Z3VE18fW8Ys2G2PCjnG73Uu6IX
	ZtO/nkiXGSAJz6viYc8Wtl3EDRQ/82lP9Wh5s5kS2yTmhPhVSa5UYKMRMo6DtBLV5Uscfp
	DF+7sovsBTG7i95/rQIGa/t/zv1Cd6P4qBg9AEiPrYR64KtIyeee/zqkSwJ8SQ==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Marc Taylor <marctaylor700@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset controller can be made
Date: Fri,  1 Jan 2027 01:51:04 +0100
Message-ID: <20270101005104.2984094-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
References: <20261226014629.440806-1-leow149@lucidmail.xyz> <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com> <20261228171740.1393396-1-leow149@lucidmail.xyz> <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Marc,

Thanks for testing this. So the fix in the reset core (586a87701101) is
enough on real hardware too, and nothing more is needed here.

Happy New Year!

Leonard
