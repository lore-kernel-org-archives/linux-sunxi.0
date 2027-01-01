Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798765183;
	b=GlOs2Z/qw3mH2EzwN/93/qbxussCp2zTOYxL6V76sO7Ex6fBo8abjXM4ZGUdCwq9bgbz
	 gCo2yNv7VRiDBsO9AOVzj2o08g5q134v4xzLYDcxhmkJyTkllivFTrry6IJqzliiiQwqz
	 ungyXGnxZmvgg9ym3hcoR1qVuZBVc3Io9KfWAQ1ocXWxCD5jYBzL5fC6oPKihAwCo6F6X
	 xFNwiNmTn8dlovxcCJOn236UbKLethAIxrtL6dRUQIf/JnCBRLge3BOkkUPtCHqAJwlmj
	 o0kJ0gdxb9R5XL2vdFN87IyOcni/q+4+pURZdaMOjnGoQYfyrGq7/Pz9FVcjeGupawQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
	b=Zp2InX2nu0zYpbMx6IDRTkRINZpKCvyq89uo8eyQr3s7oY/ZI4SHgzy3KLoKR5l8saei
	 ZezLQgcnpTmEa9T8aINYJhjM0H/swrcNxvEtpWbTo22jvKNK7EZlV4m9sJGIQJXfB4Dki
	 B5UjHc7yhag6PzsVTGepfCKIyRCWEEG3lBfGIL9aHCNLNNa+vVhgdFH9ahjDZet8bCnrE
	 K6i6ruvcSGH85tHlCCtOXXr1nutvpeV23xGgKOTBLYHIsykkPpuyQZEvR8rC5JfLwN4D7
	 PY2ivqryTotN1kRT6S7i7mi5JeLG6ZMhDyikXXNM8Te6upC4YdndhQv+g0r1rZ96LjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0w9fFtC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18609606A31F
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 00:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18609606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0w9fFtC
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86667bee4d4so4773776a34.2
        for <linux-sunxi@lists.linux.dev>; Thu, 31 Dec 2026 16:59:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798765182; cv=none;
        d=google.com; s=arc-20260327;
        b=pdXmZfcIEI2BvSd5hYrV0qVmgZ5IyQKFo3sXr6FlOH2X9LT8LbzzssQmbJyuckQKSB
         3eeaMiANBJgpbhIhmzJWYQn7/nuUs8igN9741SCieCnCpmlNHBvteJmHwGjm3PIBuyj7
         6DzSKKcG1EBYiYqmAv7rg0kl+uuvbkYhAQkJ3LE5s02G76xEmfp+yL7mLs4ok/T2XJXy
         210D+xh6tf8eouEBRgxnRiw+f+SEwkP1IHHTISjhGbLiqBlCQzuKnOOQHfLl+inot4kv
         JszH0rJV2kJDdkyavJRASsAJnicyRHT4Ms43PQhBQLFpSRmhJnlKjkwrxT12qmJnoUR/
         cEAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        fh=xVsmZm7Yt0rnGaTljKuHjN8H6PJ3da7PlZouQJtn3F4=;
        b=KaGuF7GVMVjmkWkCYyACShlPlG5CoDwHjos3+TfHixAWchgHxgPsY83mlI5JF8dCne
         FdAGesBgRyJei9VWrMl9ACR2kgTvEr1/r/fXYfzcYerargxe5IczLgiHXSCdDxyenJWG
         IrWNsBACR/SmNaNyfFBrvdVc7rbeZeO87bVgv+SuhYewKvRHreEtcmGLF1GjrX2uQ45C
         bM6Z37eOh5Ai17M+L+gLI9UowPIEVRuO7vNApnAzSwZia56wzsJivX4M35znuZN+/AEL
         uTqmFBTH92J3jQnen5e6qbSBaeI4xXuuvaX9iqdJFBHLDyA/ieupqbmaTTkuyXZ4mbZS
         46dg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765182; x=1799369982; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=F0w9fFtCbd63qro9E3J/WqVZdUQemldVmndVixGn546ih3lScdeJ5C0uYTwnSX0uaR
         3Z0vpxbWEff8zEViQTY6SoMXKND3mswbvdDKGmQmTLLk5jwiWMys2Qg/viS21fD6EgTm
         aM50K229THCVQu6ntiG1g8QxZ7L6aGg9yGaqVuD6HK/BUcv34h9k+EBJIeDveP67qqM4
         UeF2MRm+qPbtmqcwMzvfgbU+7q3/ArRvNBI+p+ox40k20x9A9D4G+idQBFg6YjKLM4Bf
         NRxqxYXL0CXt4vEGdOuq7rjCxXsrMjg7VJXtIbpaIGq9umBxX6d1vQfOzuNmt0W2xGRV
         GdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765182; x=1799369982;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dhvsvKn2DO8BMPxpMJwopM9d0erqdu7QmsiY+Z5hfQ4=;
        b=GxqXYoaB94OPqXLE+WlBVGv2Jxci5NQlMCM3LibDqI2G7g5euMfoBIOGhvtt7szOKB
         jTsVgnwTXALI+cuuUMvDJQEbz8UPnrQ4JWQTyYSJsC2YbBxyO66zqgloSkoHExdg2UuE
         +6lf1sDQQar4QcNcVtOCrf0aZ24rJWYy8q+F3GSimMnWH9ue4i2Ux4dchfHQcyRBADmO
         wmnQUCHB2Tu0fXy/IDN+fn9Fw2fWuZ0Fiz8teVQqIS8vgojm5R3Qr2V4nXoe9DZqLObN
         S0taaugeWjOo3hf+QhLtcYWEH0T1qqkSOKyI3DAGLTaZQbwjKLrzkldQxmTpZ4u+6DiX
         OX4w==
X-Forwarded-Encrypted: i=1; AL+hErHEn04Z+gzN7PoEOJZCo2FHr7F9eqexTSt1AwfrwRihRQ0ES4teY2BR2DzsG47UVaMQwd6p+Xkx4Grv8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFpD3NLSTcdEYFbT7lkbpfJfdcPn4xhIf+TvPNAVy4bdkn8+EKG
	aJRwqcrefebYclaJ4yc+T45Rf/OppWiB1YFBp3GYfv7+o5CQEDoyMc9NfGMS2NgQtBg9zm6glvP
	WDR0iQfZRxO6/Mhybmb8qM8s5GmoVtvo=
X-Gm-Gg: AZFdTZfCG372dQUumH6I0Zs3+ifWcmhxQ6Gn3uwrCMbwk+TA50LQfW7XxNfGhoFcvuW
	A9xViGEHfUv4rMkEMeIi0ZoDpTmKEq3Y473OnWXbfUwaQs79Sf/sdW2HdEU9f+NLIDZkoK1+Fcw
	nVRn5CLuzAwDbP2JB3OnbVf+TrcJbyXnA5GvWRu339e6TRiCTTOwRNJmF0kpKLv1FypvAmyjchP
	+Hrftofz46WbbUox84bMYhjf0wnsoG+2rg0nUQSaWywZkbkNW182scWnSTPTV9NYQ7INGO9Tl7s
	UEM0WDLN3q4DUYeGq1F2aHxab2DR34JLN2GfPXmRoQ7LcuSxkvURh11UX8KjD42l/64brsPq4Uu
	B0pa90RU0ik7AUQS6mmzxrWBjlqMGG5fL1BUalRD7AdyuesSaeuZT5vwN
X-Received: by 2002:a05:6830:4129:b0:866:5cc3:3b96 with SMTP id
 46e09a7af769-86683ee540emr25939749a34.2.1798765182072; Thu, 31 Dec 2026
 16:59:42 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226014629.440806-1-leow149@lucidmail.xyz>
 <CAKNLDZNU=bFAip=qrxFgoOLF1PnaO0sec6-uvMm6JpcRCY3k3w@mail.gmail.com>
 <20261228171740.1393396-1-leow149@lucidmail.xyz> <CAKNLDZPhj6h8vH6oqH-nEwGpks41_wvxLBP2o7AE_=GZsA-i0w@mail.gmail.com>
 <20270101005104.2984094-1-leow149@lucidmail.xyz>
In-Reply-To: <20270101005104.2984094-1-leow149@lucidmail.xyz>
From: Marc Taylor <marctaylor700@gmail.com>
Date: Thu, 31 Dec 2026 17:59:07 -0700
X-Gm-Features: Aa3M54qPSupoUKpMHzj514_4mq0pFsn1CcrGZ_L2axrGMnA8OxTPC5dijkfaO_Y
Message-ID: <CAKNLDZO8ZdOCGAeWzRGE5xF4HNuCE=WKGWNGPOR7ga7wi6bk8A@mail.gmail.com>
Subject: Re: [PATCH] mmc: pwrseq_simple: Fall back to GPIOs when no reset
 controller can be made
To: Leonard Widler <leow149@lucidmail.xyz>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Leonard,

Glad to help!

Happy New Year!
