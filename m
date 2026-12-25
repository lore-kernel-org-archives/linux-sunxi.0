Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798195351;
	b=YLRzvU/n+QRXn7VF0eYeERDakbEsGWNRvXx0it9VVL3OyK9//sQq56i3cqDp5Rh76vYf
	 GyFcl+zQAX0v8ZF1CmJhPkkwkPgZiHO9P468bY12KCeQsekpvb+q+tzZ4HamC0ChtYB88
	 gH+sRhCpTTsXeCb572fuRW6koHNOLjBEOdv25ATWUUujqI76DaK0cJ0BPEFfv6+ZMIQ+3
	 UiIQ5Ev5hocjj9EF0krcEZM8viGVrzc+7sqhkQ/S3Aa4yLtyuG94iAK4XC4cMs1YODojQ
	 xCK46CKXh/i69AajcSGwXnvejZsOvoG9kaqHf+MXTzIsd734o/XkSWrLfnCXuEFYBOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
	b=Lb5GBGbcvUfHkFIEQ2MfQds8RWhFhMGO15RVYWnOYSDB/MQ50ogeyQK1vry6421FP7ar
	 MRTsHG3cP6qPGbBI7f4JuWLBLTsxW3lGriqZsayRzhLenS3ClBvJB4uXnAVzq7Ukk/Jn+
	 PjQw5jSDuzpjLCY7cKDovlFTgHL0ycGZ16ezBno0lCpZ0mGJYHMJxm9mTKgLGLLuyp56w
	 xmIRvaYnxFJ0qbWM2Kh9RLzoT7oemvKy+S80UMlPkHr1j1QrRilTGaQNcQ2cP0Tl7WPOW
	 jyOOIrlHwBRv7akSV/C1qhfbcHlxU1pedkdenDLGQU6i1C30W6MB9oJ3wD6kl6Qt3EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cD8hMfJp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910F2606A320
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 10:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910F2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cD8hMfJp
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f7607efdb3so30963725ad.3
        for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 02:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195351; cv=none;
        d=google.com; s=arc-20260327;
        b=HBaZJUCFrvqEq9Ao83HawlkwUuRsmlBR2onlOprhO/b0uxQWtm5KCcVB12AnW8rAJv
         B72kp3x4RjYEZWuENO1FfCIO/lU8qpyFKnJBql1BIGTse/Fc6lNZeBLIj+LQLeqXeSJX
         96e3ID1g2SwjakEj1pB7CO9ZrYRlmOoL0dQMv640IaWYCweD4huCymQsgk2AQ/5S9v5W
         Sg+BZUwhwfJgtPB1lHYYpGi6CEiRDbywesCiVDETwgy7yidWEqYivdwMB5d58+V82aC7
         q8VyMyP+CLJoRCxF6TCJa5pGON3yYkp1Wd9leuwM2AXOJ1JrTwvi0BGgei/2cvsMNdUi
         6Faw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        fh=IwY+y2AjH6dYKKjsmiav6oGYmzWfmATwEqkeJbB/5OA=;
        b=ssQvghNYaXXwwBlbffG4GAHUVPbuIRfgKeCix9bmPTcZ79gPSFbIDttgdEN4Htsom0
         nmQcbeOssQA3T1aTj5m8AYTTmSLShifnuIWA8WWFRNjOu4Ylz7P8A6+i5oVaoAjFcRjA
         ifrm+NoMmoY2WqnToW3SFXCEmENi8W9203t6RW2woM54BaUOmfHilSJ8QzP7IUCg77Ln
         qHb72qlKJ82LzE2tW4G23rea9EBJAD5/fBeun9VWGtLeaMAi69ezLp05zf7Wpz8Jh6c9
         JzCATmVr7NtBQCo6Mc05IePxQ882Y9DKxNdBgXba+X/N/BRj+Ju5gwISjsNCsQyA/8Lf
         +6+w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195351; x=1798800151; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=cD8hMfJpc/g6BBWsMJikES2zc+WhSHbVE9kwDA07McdPIqD3Am8s3pPENxxIaZbCk1
         isbe3LEHqlxTXGxrKlSW6TAseXOYGdADHLm1H0QjyR9U3xMkvcy2VMob7Qd30Tu8DwTg
         /JCOzWfVBnRT9pWaCl/h/v1783+HkYaoMfvy9DBMzuNj55/GVbqWhdeIwbrMfcIv+Df/
         omXT+yTQRnm9E04E83El7g1ud2xnQyBw0JJ/0AiD1/hFx+CvRShvQ4HfzL6QkPTvj+aW
         I4AwQZ8NcEGOFWWnewxUjm7xJ4IgXr3UMd0bdA7HHa68ULgGvBpaa6TWis3KYD5RhlC8
         KwoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195351; x=1798800151;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sjDzlIN3b/URvHVWPhQ+G6L5KFN1VXcU4MnctxSw1Rw=;
        b=q2n7wQJxibsd8dgMHBOKw4Szq/4yBelGMf5cxwe+RhC7whq/11zuToHi5qp1KGZ6/2
         1V2n01KLQES2cpebM8bXc83nIK1O6aAnNlNtDSnQ4TPKqv/F+zCLHmuTUu1SCJq6mQN9
         7wv7MW5rjzzEgK+jq6s2eFgt4MhM/CcBgCgnEjJeAQ5SD13uqnPVD3ppNRvVSMWg3+5j
         uqfQ+DCPcK0A4MUn7rJA+Wbiy4wKfHLp7EVce0htF4cY3A4JfqRWnhYUpVLTFEk5v/sw
         daX6HMldBHBd+cZYajf2KM/cqlW17yOzg25A6ryuVhqxFIhNHQ3/hRnvPGMaGJBr2Iea
         2fsA==
X-Forwarded-Encrypted: i=1; AL+hErFhdkEKq4VJLPV2m/9QTval1nsioVUPFl3y7lFdgZhyHoWur0A8gSIlOqkd5wEKAXpRi1VyluaLq2Vasw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGQR7WmXx13ZcZ0oSFAJ4f8klSCQ5jxcnmVsguP5ELQMbouLqs3
	BEBQ8Y71h/ROTn/Ukp8px0b+ulH+6Saa1FjZLSG3ACr6S0X4kFoa6u4mq8YEfRYt0MffbNAU6Z1
	nF5MNM8eZZ4Xv4x1WmEMA1V0H1zN3bh4=
X-Gm-Gg: AZFdTZc9t5pNuTdw8tuLdj25SrVNYLREme8oD4bAzp6gvy6MB/KwpCiJcPBxjX08PON
	caBCm+045Ifcc/f0qoiUO8ZKtL7wZoEFsS7qfQdGZqQ+DducdhUjvq7tUfZ4UTy/ueBFWPHNr2z
	mDRA5Vy2HQPmXMdyql9xDqWHSrHftX76qu6q1YgTmjkxp0DkPMzeNLkvwnIYT+elMvNC1NCjmaK
	U6yCs1Gw2/qPM+05TJELTqVRFZaWzMAHIXKSkv2qrvsYRfesNCrnKxUdHD+M9tFXBbFSW1jdCxM
	DZA5bFUUZNOCtCZUEGDevNx+cKuyG7sTUA8qCFDkq+pmzQtsecRru7KCyTBFvAnEY5E4dJomipV
	RtcSEdav2wbwkeohU10aEOPRW6N/PYvNWeGXgGv2HV/qVqvFKwW1X2JXPT+yuJSeUDtLgrrUksY
	zjzeoHb9yd74vP/B/ArRimyNxcPXJ+SvShfg==
X-Received: by 2002:a17:902:ea0e:b0:2f0:3c38:9133 with SMTP id
 d9443c01a7336-2f77236efa2mr96059565ad.43.1798195350832; Fri, 25 Dec 2026
 02:42:30 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
In-Reply-To: <6b9ab8fa-b483-46fa-bb93-6940b4b578f7@floating-gate.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Fri, 25 Dec 2026 10:42:03 +0000
X-Gm-Features: Aa3M54pJkzZnIFTCzFylSaz0MTqLRHDtLeX_s-GCGkJTIhgrBe9vg5fmhdi3-GY
Message-ID: <CAAxh=jvMzahSh-jYtq942aigQ-JCJwD5c2KFPoHo3UDew+Sj4w@mail.gmail.com>
Subject: Re: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to
 missing pinctrl fix
To: Kanta Imai <work@floating-gate.com>
Cc: stable@vger.kernel.org, gregkh@linuxfoundation.org, 
	regressions@lists.linux.dev, linux-sunxi@lists.linux.dev, 
	linux-gpio@vger.kernel.org, linusw@kernel.org, sashal@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 25, 2026 at 5:36 AM Kanta Imai <work@floating-gate.com> wrote:
> Could e7876aaca263 be reverted in 7.3.y until the corresponding
> pinctrl fix can be backported?

Yes. The three patches of the series need to go together, but only
the DT one was picked for stable, so it is better to revert it.
6.18.y has the same problem (123a453356bc), please revert it there
too.

Thanks for the report and the bisection.
