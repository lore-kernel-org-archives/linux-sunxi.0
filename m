Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796698748;
	b=B35p9jilKirkIEoOMarUK8+4tAjT3JJbVDq71WGR24GuaGPJBQz9LMfV+bP5MTrEhHJ1
	 UUP1GQHP1biCO1S4DXU2bFL5gdjyRweSAbpK17+QOUoI9KoH6BxnBCLbBEq8ebIQiev9T
	 TSHFnGZRIIn+e9SNCZXtmiTa1B9/5YS3sMjx0kRKw+SO833orMjmfzr1/MWmmNzBZO9h/
	 0FUTaC/Nvsur+sVzq1vALzCnPHwKmEQFEPBtixMyze6MZQQnwSVedukDyW9nYii8DN/Fy
	 NvEF0CIZF+A8v1z7SfiR9tW6PbLX6sml/LyzWbltCiz2TRAdDtbn29FoGh935VYp+Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
	b=IUheFNmPyBlwoauVh07VwJtoY+6qnKO2oQkSssaCxfh1vI49w7Aq9Nbe9ulYHHmpL4cH
	 f7G7Peyycks+hfu1R0NfHWHvXbUXf4nv9mBSUDvwIWk8bNRr7eq0Vp+dctKfHP/UAM8Bg
	 b94QjPBGysMkE+2SSRCE6fcqAXtmqj2Dt484gboaM8UUZT0RPxRIM4BnyJ5DZkNJO0Sji
	 Hi8uHWulI2x7xrRksVZDo6u+9CtvfQuK2TwhiE9HrG6v3Y4GBii74IikfdOWSa+B7teia
	 wRGMT30h7+WkFZ8E6sLRMd6CdN/OG9a/xUzgSTQznE81n5cpjQLLH0Sc11da4fgtAoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T0lb/bD4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE6D606A333
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 02:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE6D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T0lb/bD4
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67c0bd676eeso2817149d50.3
        for <linux-sunxi@lists.linux.dev>; Mon, 07 Dec 2026 18:59:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796698747; cv=none;
        d=google.com; s=arc-20260327;
        b=lAU65yUl6W9l0Jy10M8CPaaEerDMGE+tYoSAHrR92lke2OR1OY2EHJpMdIU9ersGCQ
         JyNC62xjpymhUF7Y1XY7/MvX8VkQ25ZaFqetSwEt0KufpPwyfKDLMuM4sGOV2jTaivUX
         PGaIzWzbmh2cyii3m7sNRdEk4OLULcDuq3ZSzdDyKLWdrgo3YTxsoXkmGW/tDIg6bWRP
         Ofrg2jPMxNmIqWmRSCzkiMrthX593cft5+hehdvbOKPbNciSrXIO0HAPgLPgOzOI1vfM
         GH+Bq3/Aa4t77r7aemCvTleo9M3hd1LkToNYw+j2uIuba6GKZJp3c7mfd5ur2vnsm/2+
         jqww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        fh=Np/fmQwlWzkeSg2QCOVNPDwjMiv71auoGHeCqRJ4zeY=;
        b=iJbGtwvRb2DwS+fg+hcs9b5N3gY12QTZJXxxKFi8n135h0aH0tc9EWcjpdCQbx4Pqe
         mqp+f2jEWaMx9VeMdY8zzHFcCPGR/vvH8h7pHOHFal1248+DqjIl/LJZ4tARehkamiL8
         ML34W5jxgiYveSILG6dqOOmANi8ff5NbEXWaPY/A/Sqn95vpJAAmij20y/DXoCmx3Xy2
         nQqHT9JzGP8JGSKWWHeAQw2J/dVqeNjRfNvoeTUNyXVoxyNfX9DLbe85p9vYO1sNBFDS
         YfZh4a6L9Zrfk84Dlxn6wsWTbXALHO+bLuo39L5JA2eoGIt7J+Oqt5hUtnlkpjVHmexI
         YtyA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698747; x=1797303547; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        b=T0lb/bD4jphoFOyItvLUPRYMH4CalMaiuuCNeP8iCkkr0qN02B4Qm7YKqdXNsm0i4i
         Qg1WDjDMq1N1NY9TVIssJBYLsE6ZGSAHEO8xs+4LdUgJsK88h3uGPQjBdolpZLWs4U7w
         LcXQX2uOHLyt2i7/6J/TmCr9CHLSWmYqNmIWEr0mQHg0CDV80dDA1tuFiWROb7l9ZnRA
         Yna+jK5HMUbjlY+9Kta4IIEigXpTWzwgNT2tIjr1uiNxS4xglVWiNE0kCUtQN8bZ3l4i
         Z/jZuTJNoMB3QQudR7KVkfo9UyEwlKFlf+MyGBxTVpgzy0VFxYM/xs0pepfCqAuT0p2B
         mT/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698747; x=1797303547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XOBL10S8ipFqsIMvV3QR+cHbrUZuRmzZ7r2b5qbiQb8=;
        b=ceMBEt23pmFAL4DZz8nJtRjJnpNtOyjp6qmtLiqgfeVjskCFFy4Kt9asEKEurNpWr6
         pBTeKF61srsa738oAUPc1IWTMygzRjd1NjjRLYeEE5FyRH1c7XIopLTGAFN+l9vg36Y1
         pEg+ATV8WBcrqpFPnNzNht9nvlfNdLUU7DqO9yyuBT6iNpv8nUoPVzlanBDgCCsQSdu/
         ONUCsOGY/0dDzpidk343R6n1W60Ws6DMdz/J1DBZ32Bt/zwgiVhToqcQ4qkYSmH/B+lM
         zt68eAqcQIAFfmhhXejL7egTa5bgq9qxLWwgD9K98TFxaAWunJkGQWZZzgyr8N+oDcv6
         vzYQ==
X-Forwarded-Encrypted: i=1; AL+hErHT7W3EDirBpEK1iIGRj+kyEa8ZGUIy89qcv45sYXtco3iqabwOkRViCeffWyyUwo7k23KDfXM6Z9nduw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEF8ZT1IzoAmYBAZ6O1yb0Cg1my9tZs3uGcr0lFP0EMvhPZTzyx
	uesKxr3ICyMCqh7UElq/scvmH+fPkjy0jr1qZb0l3k86QDfUr8FQm+LbtXUWMTSdmr/O4MAf6cr
	c7qAC4puca4H1BIOeOADfZt8quN2JvA==
X-Gm-Gg: AZFdTZcvWOWnSZh/Zwh4vvXAh5binbysdy3ESqFMiFuXwdUxykT/r1zNoIixCnzQTd6
	1+8czcp4ViwDqeu6JrXzf6AwfAioDeINQVJQ/gjyJzCjyrDauT1UcLZJsayxY5bi/Ea3A9cxxWy
	W3ShihQnqKavUuTBnZSD5J9aQr7M62uLW1N069m9uLXS8HhzHdicgz9OHwfwc6tHf30EN7UJIIz
	YjOmYi/Y6d/M3SJgtQQasU7ulN3CZtlTfpH29MAJ1fBTQ3PupMRJmEQq3KNVzCXZnD83VItcDXm
	1XBJ39LXa+pNDgGh3wB9AohaEGpC5j6HpajT60NHDW4DglRlxJRp+PhJrNEaufkqqQmIS7wxO2z
	geK4GmsHJKl9E+SwiQHGwf5TwWSKorJv9Gh6N2/fXwDMTSvDD+4ImwHVAB+Kngwg03j79CgjVrp
	C+dN9XxowJ+o4CI0o=
X-Received: by 2002:a05:690e:1916:b0:67d:bda2:a517 with SMTP id
 956f58d0204a3-67f7246f7dbmr5843399d50.90.1796698747337; Mon, 07 Dec 2026
 18:59:07 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207-k5c-dt-v1-v3-0-e133fc771748@gmail.com>
 <20261207-k5c-dt-v1-v3-4-e133fc771748@gmail.com> <sashiko-outbox-255641@kernel.org>
In-Reply-To: <sashiko-outbox-255641@kernel.org>
From: Rajan Yadav <rajanyadav0307@gmail.com>
Date: Mon, 7 Dec 2026 20:58:56 -0600
X-Gm-Features: Aa3M54o4QSeS4gEaYsMPTv2MtH29b1UtZAdPsObsk4lLZKSekbaaV2EmHl3G0Gw
Message-ID: <CANxy8yS4VMuAdN51m85RFm35QaqkVN_rfXbuZPeVfwJEekB_AA@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: dts: allwinner: a133: Add KickPi K5C
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 02:31:00AM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does cpufreq fail to probe on this board when the root compatible only
> lists "allwinner,sun50i-a133"?
>
> Adding "allwinner,sun50i-a133" to sun50i_cpufreq_match_list and blocklist,
> as done for sun50i-h618 and sun50i-h700, would let sun50i-cpufreq-nvmem
> configure the speed-binned OPPs.

This is already handled by my cpufreq patch (applied by Viresh Kumar)
to the cpufreq tree which is also part of linux-next.
https://lore.kernel.org/all/20261104-a133-fix-v1-1-d0b5ad3d4c5d@gmail.com/

Thanks,
Rajan
