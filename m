Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928404;
	b=ASUwHNaCnoS6BuKjWtm59JQ27Wm6L5O6BleFe7qg8bjf2FwKQjtBamgLIpuVVTHIYLzK
	 QNt2XxClyTkGSUTNt2/yeEEeG2TtXqQfG9agwv+8JZTFBZxkzqYlCe4uBjODU43BIKpK1
	 N0v/uaF8ofLmrhVY8AnXwe2B+rUewudNfIJtAVvrJu4h8Vsz//yT0B3QEzkq+hXptfGUC
	 cSQmONbiTI/Y02SeXFJkPW4t+ZPzQvEuTjjSWh4Si0tWY714vJRPKZub+Vl3fVCCvDBVN
	 bcC1jHe/RWq4Tz5dxAoTk883q6r/EJHHRUoFgKI27YRH+WAtRIKobVjBWvKWGFm/OkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
	b=IyT7CPgNbMVwXUol+Rtpa5b9l+QJdmhWmbAHquRNrZIMLLbOWvgurMI1RB/GzTdjhqGe
	 iGrnHRJL6oOKbPuzQrVCEUhoMB8QAIkQYG94DS63LDEer2qknS4gy59LIJ/PZ72a/fb/5
	 7vPxYEjDn7bO9metm+BRJfoH9wHNLwc59jOhiyCyXcOYXMhOM78+ISxurcStPwtrsy5xk
	 VAS0AuVXaU3dZfG6kY9DJMURYpN7fk9xG6DPf4LKM6Vtj9IkKio1Z4T+w4M2DKl/DoUnr
	 m0iLCtcr3Bbtgrfkcbc+/O5zjfXMu0hAgfrZoGPjvO+TRAG7ksxmxp+by9TqdJHWrgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BosOYm5L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72062606A329
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72062606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N7MzThuf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BosOYm5L
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWwRY3228267
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=; b=N7MzThuf9nq83wHu
	4/t78+ZYQ/QZonQk8wvi1+V0oi6p9KUBneB3VCEV5dP34PnHyYWWkh8aXpitQ5k3
	Kaz3d8Mm/DK0MWJjihteKLq2wMhVaXrGDlvmpGPClxkeFK3hwG7F7LBy2h4PTpOz
	ItLSllH7yXTmwMW9Ne6aD7ENrJ3LcvoVFHKWprSEYcwnovWgDzglVQAGUpp+VT9p
	o5R2FMKR0XdZTTOwF5LDMf1c2Fwc5+tcKGcY/UzgEVSClu9vG6ftBZQSy7KIoCtE
	h7t4+DYT7Fcd8YvXKOf3MO2Vdmk3Epl0iimQ19PQ+/nDYyFHmDsGTLCs6aKaRSbT
	4jPS7w==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg9dyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:46:42 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso494277c88.0
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796928401; x=1797533201; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=BosOYm5LzDWcpYkq9DzI6BsZ7RNLGYGFcotAf9DFb9lU5tbCsB0IYHHqB6sc5gUJfu
         TrkAx2w62fFytbIXuDYsOhjt81BBLvCrny92bmCcJrk4LlkEekGG8TXVdnW+uGm2bci/
         ZEr1xiDlESOMQizSgP6iCcU5qrX87D2xTenfnLpJUdXiEYVGdxo1HwS2E/IfEOjUehze
         tRJWZZ7W6J2TRkB7v7bhe3KNKidx9S3FE56UAR4/n3knAH+D1YdBdHdeHbEUH3SuoKou
         /2lAQkBuuE/ztpj/VR4STUi+G+yJGbTULVCFfHSxoybEAu9D3DYRZEPE69uCuwNv5B9g
         Ievg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928401; x=1797533201;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldLyL5H19xAB6a18K2ZnNHsNWQHNm3OdEs0UBLuzoxQ=;
        b=dM4AAf0/JP2yBKubyaxDMFDzt4kE8yERKYscGN1rZMzqE8SsOZHxFydSl5rVz2TprA
         Matd8O0CqaKsXvX4djWyXa6TFCg7xoGsjhDa6chX6naPrt1qlWlvDu5a4zcGmX2dPZ+p
         Z319TlzRDltky+jd8+8JSsbZjk7idWmFBIiw1pSn+myJwlthI1elWWerKeiJjvfRbYJz
         OCcInhBtvCn7zGpIDrz220vRyETo8jqottazoqvyACZaCx8dwekZrcAEzKkOH5tak9hy
         31VTPfY+BwRkytVwBss1vh6IeJOJB7lLEYFhmvr2gt4kG2VK0C9ZPgJH8M3gpyQp+N5W
         X3ow==
X-Forwarded-Encrypted: i=1; AL+hErH3iZeW/vt6d6m5tu4KW7+eOmCrKlKzkTmPjiBsiiTrzJiOXmfV90Kinm75Qt/5iAg9Djr3vJ+M6EN+Qw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/h+P2EXfa+NO1eFNQe1qbIrUWTsQXm6IPQNPqKbI+c5i9LKEEL
	5AjYl+DCP50iU8ESuD2G4OKoewEZUzn0YiN6EjzatDPHrDi+ThL+A4GDe2j6HdZWV4DET2LcFzy
	wn0dm8h6BWzUpacNT9JcK9L6SofW5dDpBgf2SsQJznjhDvETo1CWXM3CAsXPrXnP7+Q==
X-Gm-Gg: AZFdTZc62ddmNix3wUHOCMPuSdnyqKMiFEMZGB3N+tRAJvrTeOKFCBOj1imYTtdbD2C
	Ha1El+MXLgYCQNKf+DhljVCKmhSxKoMdqKbULLDQwC6yHABYrnpEO5Rbdj3YtIvkMm90Sfnc9Sg
	YOJ9mOBrGuKUVQt3t9fx/oxURr/0HQI8yKh0Sahs2gsz/Em/6Mnz3K5A7eEPSYpYkhRT+Dp0hl+
	n90vPf94SEb+EmNVe35fotbVZgQ42qaG5kaXoM5mhBfwL03gPqO1OWQPDh4ZilwQWV6R3g+EuSg
	MDwn6bQc1ewv/TQewojJeRR7exgzz0o9Ftwj2eI6kd5HfAdNk/3vwfPbZlQWG5AsYnz879JgPG2
	455Txb8AQzGJ934dk3DUQ9ycnenybOoDBm07OfZUt+5+WV6ODWzI3eWKp8a+qUMGMHa32+Bw3Hw
	==
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437156c88.1.1796928400896;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
X-Received: by 2002:a05:7022:b194:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b614d05e4emr437122c88.1.1796928400142;
        Thu, 10 Dec 2026 10:46:40 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b615761ef3sm294712c88.11.2026.12.10.10.46.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:46:39 -0800 (PST)
Date: Thu, 10 Dec 2026 10:46:36 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland
 <samuel@sholland.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 6/9] mailbox: sun6i-msgbox: Free IRQ before disabling
 clock on teardown
Message-ID: <20261210104636.00007e4e@oss.qualcomm.com>
In-Reply-To: <20261210142101.2525555-7-lee@kernel.org>
References: <20261210142101.2525555-1-lee@kernel.org>
	<20261210142101.2525555-7-lee@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfXyVJGBAy4cPtw
 kFtWAzvu3zGM84fURxf38mq0e7LA2Zhmr9cmCJd9GeJn9vlE7PZA5iHvp3777ZIYRyZSUskaKHi
 D6xTnlN+68zPM5Jq/pXofJ+w5BC3MuJVMGItIhy7wXhXQvlKRtnK6wjgHBVo3pyTixtF+pDjJ4B
 0QGQWdAwhg9sdfbPz16ZCcBQ+s+jEJaSvqy/+E9qpdRbtideyYJv8LLRZTZHuMuAPxIMTagkaYG
 fEypcgijvUc6XmLx5QBvxNNTPdGpZSNSADCgx2F25bMOTfdLYyzBK4QaqamCDpJOPEJ44NYgwnA
 /t2UGQHyK573Xn/zgE8+srX5MVJhGQy4R2Dh1a5VtBmWk9yJtLUnutXsHmG1mpifEJ/90LYEqyo
 wv9lFZGZkW5I5e8FGV0amHszL7Q69hlF6pgbewx3V5Tzji+9rroZhCoQNtPP36gOqL3Z6HJOhdf
 iH8s3xotVX5vZ99ycUQ==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1af392 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=waC51jCjZnUow5u_IrQA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: xlsBLp5ZPEltLNqHOyMYpZpzt5yl9dQx
X-Proofpoint-GUID: xlsBLp5ZPEltLNqHOyMYpZpzt5yl9dQx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NCBTYWx0ZWRfX7rGTh7aAuFEG
 R6ZLXZaKP+4+1CXfJz9MlitM/afrGeu3OZmtSCZcdaF9zAThGp3rLo1hsjeXZNZLKttkzBWCxji
 CprdxD1mtmDS9L/IGMGLeGp8+TWBIus=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1011 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100074

On Thu, 10 Dec 2026 14:20:28 +0000
Lee Jones <lee@kernel.org> wrote:

> sun6i_msgbox_probe() requests the interrupt using devm_request_irq()
> before initialising mbox->controller and mbox->lock, while
> sun6i_msgbox_remove() manually calls mbox_controller_unregister() and
> clk_disable_unprepare() before devres frees the IRQ.  An interrupt
> arriving during probe failure or device removal can access unclocked
> MMIO registers or freed controller data in sun6i_msgbox_irq().
> 
> Retrieve the IRQ via platform_get_irq() and register it with
> request_irq() after initialising mbox->controller and mbox->lock, then
> explicitly call free_irq() before disabling the clock in both the probe
> error path and sun6i_msgbox_remove().
> 
> Fixes: 25831c44b0b7 ("mailbox: sun6i-msgbox: Add a new mailbox driver")
> Closes: https://sashiko.dev/#/bug/linux-b10c9846-995f-40c3-a18c-97b9cb0d0611
> Cc: stable@vger.kernel.org
> Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
> Signed-off-by: Lee Jones <lee@kernel.org>

Dumb question from a drive by review... (waiting for an LLM :)

Is the mbox->clk used outside of probe and remove?  Doesn't look like
it and if so why not devm_clk_get_enabled() instead of manual enable.
Fairly sure that resolves the same ordering issue as what you have
here and is simpler.  An not particularly adventurous follow up
would also use devm_mbox_controller_register().

If not, this is fine.



> ---
> 
> v1 => v2:
>  - Collect Reviewed-by tag from Chen-Yu Tsai
>  drivers/mailbox/sun6i-msgbox.c | 22 +++++++++++++++-------
>  1 file changed, 15 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/mailbox/sun6i-msgbox.c b/drivers/mailbox/sun6i-msgbox.c
> index 1cbc4d478beb..4c5669035420 100644
> --- a/drivers/mailbox/sun6i-msgbox.c
> +++ b/drivers/mailbox/sun6i-msgbox.c
> @@ -12,7 +12,6 @@
>  #include <linux/mailbox_controller.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> -#include <linux/of_irq.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
>  #include <linux/spinlock.h>
> @@ -48,6 +47,7 @@ struct sun6i_msgbox {
>  	struct clk *clk;
>  	spinlock_t lock;
>  	void __iomem *regs;
> +	int irq;
>  };
>  
>  static bool sun6i_msgbox_last_tx_done(struct mbox_chan *chan);
> @@ -255,11 +255,6 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	/* Disable all IRQs for this end of the msgbox. */
>  	writel(0, mbox->regs + LOCAL_IRQ_EN_REG);
>  
> -	ret = devm_request_irq(dev, irq_of_parse_and_map(dev->of_node, 0),
> -			       sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> -	if (ret)
> -		goto err_disable_unprepare;
> -
>  	mbox->controller.dev           = dev;
>  	mbox->controller.ops           = &sun6i_msgbox_chan_ops;
>  	mbox->controller.chans         = chans;
> @@ -271,14 +266,26 @@ static int sun6i_msgbox_probe(struct platform_device *pdev)
>  	spin_lock_init(&mbox->lock);
>  	platform_set_drvdata(pdev, mbox);
>  
> +	mbox->irq = platform_get_irq(pdev, 0);
> +	if (mbox->irq < 0) {
> +		ret = mbox->irq;
> +		goto err_disable_unprepare;
> +	}
> +
> +	ret = request_irq(mbox->irq, sun6i_msgbox_irq, 0, dev_name(dev), mbox);
> +	if (ret)
> +		goto err_disable_unprepare;
> +
>  	ret = mbox_controller_register(&mbox->controller);
>  	if (ret) {
>  		dev_err(dev, "Failed to register controller: %d\n", ret);
> -		goto err_disable_unprepare;
> +		goto err_free_irq;
>  	}
>  
>  	return 0;
>  
> +err_free_irq:
> +	free_irq(mbox->irq, mbox);
>  err_disable_unprepare:
>  	clk_disable_unprepare(mbox->clk);
>  
> @@ -290,6 +297,7 @@ static void sun6i_msgbox_remove(struct platform_device *pdev)
>  	struct sun6i_msgbox *mbox = platform_get_drvdata(pdev);
>  
>  	mbox_controller_unregister(&mbox->controller);
> +	free_irq(mbox->irq, mbox);
>  	/* See the comment in sun6i_msgbox_probe about the reset line. */
>  	clk_disable_unprepare(mbox->clk);
>  }

