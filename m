Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380157;
	b=1U+S5AQaursvEExgHlmQdaST3Pn17b+NBdm4T5MNfWqULIvFDVz+O5xZDQ0UTkN0uoFE
	 amDCeNzHAprwaB5D4j2dEhvS8/Hs/eLo8Pb/HVlwAzbYCC/zUZerIjCt770FeCuc1USAO
	 BKDcMGcigKBTLsnbo58vGwccAopC8BTOtLIramD3B7jiBjkpTXE39Ctp8RFaiQ1HaRG8e
	 pATTEvX7JMvBPruvz4DcwYmPOiUjxwaydXO2ZAZ6ArnCMJdmCdtLmBiKJhn8qFKzV7bAK
	 MkgDm0A8d6xEGsAk/fmjy5BGdQ89LYFp+ZU2BIEoJ82HufvYuHpfB5+BaunUgnFAxDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=ykGYqh6eSWcEv/DpC5tWj7Nde0F6XdWm0cQ+rKhQ4mPHOP17HNPk5gX9I0d/3sx55Y0F
	 5+L9ee4NBpkf+ivzV0QW2YX679PLrnyEwdG1wAtb0Ltyn3gTwk4fSJv0n+gngvWwHJQTN
	 G6D41P+FYPXA3clb0PJJzgDjHKA5fT/GnY6YMVyHxXZSER9/y799fMAAcJPhOsrrz9/Cb
	 LExdhvKoBvB64Phtf7RO4n/KxFf7ZPwbFri2ZUezXqg1c/eHhTGHg9MbSijkD2lUKyhXi
	 0qYAqgVv5J4rVb9I0pwNOcqilslRhUaM6RBX+KY4Ycp9Kqok08m47EEOF0dHgiOhn7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fo7OJ6NY;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0635606A336
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0635606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fo7OJ6NY
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-844a8bf7e25so506372a34.1
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380156; x=1796984956; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=fo7OJ6NYBhXUQkei3ENQAvnV9jC78+g1lWwUZueuuUDgcN/awKSBwOOKOswopJbFOL
         bMjNRLiVfONLxa73LPsR/N2yTegW6QTn81qto6FkLaio/vJhPSj2uMujKubrepUKEsym
         YEldTgoqyqzmiwdFcCrKygJq1P3okB8WCg6DYNOlYqSyYDn500bqSkykemjrrDFDfEQ8
         B/DvgEDpUN06/5SZ3rLv5UBfahf4Lu92bDfoPNnx2qwOLMKqQOOTVOudpzcWy84B1I1C
         N/C277d2MXAh4a9FlcaGMWC/ziYGtyjwq6YN5vuacYLFMOpzPnS43xC+W95A6ZMEg2Hy
         uHkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380156; x=1796984956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=SGHJq+R10Gp85MDHFmd6R3i1Z/jVcvXxQ8CpP8oBX0ND22kNENUwC2fk73K+RZuRWV
         YgLqqI9Gv/VI6+U8tcD8OqMGN7ZYnfL1BdLQfW3gMwImxolT0ZdU3gyfMEvtUxGaud5Z
         PAF1chPVTg9dH9wyDbUoq5AT25/EEWK9ZBFWEPxA7CLOx+O6jekjcanVLflz7R4IBOQQ
         2Z5pp5XIHtOHF3sGIgoJ1SpFqtkyZcu3pBXNN5swSHlj6EcSeOoDcTSdC/fbV0udukuh
         gm/GE1ehQNR1snoYoC7DeGpPmVCuPX52zfCji9+vA/JyQ+l43GqDGMa96T+APQolEv9M
         j0Bw==
X-Forwarded-Encrypted: i=1; AL+hErEZ2ep4df3PrSikmoaZvXQBZMSsSAxXX20Kkcf96JZs0uskhYgZlIry3cDybAVbngJ6omwi0OhKeDCPGw==@lists.linux.dev
X-Gm-Message-State: APuU4Z9klrK5fThmpbZCdEptcD9R4D7gnWHLIoLX2+pcUU/4/kZePXKn
	AjqVTkcX1w+YPtIHwmiZLjmbsCwkeWDjVrTpozhija6u76rWb0S0O53E
X-Gm-Gg: AZFdTZffXjfcQg1Nvknc9m+WONS6Qz0MxadgSWbCDQlj7VN7a1SXLk1pYt+tzPuXhgg
	cycEtTWA8ATvSpZ1SwI5rHqYtnD0mvWRYeYVBS6nZ1hs5WcSxv+ouBpw2qSbhvHmJKaGMkwZbOl
	+hxU6tknOSFkeRoGiTPg4vk5w9JHaNnbXOl9AdYVElkAdj3ORGaN61iYts8zqzaLhm9nCZrrrDB
	ZqjSWya09c3zCY8csb3vLSNz2g2GtqMZYcu3nM5IinZp8/ZrUsxsBHA+4P2KaTNuBrIqDh+aV16
	V67eFaq1+rP5zyuRkcbgAa4seKB7u32fsLxk2i4luGWhG17Z1/ehHMk49jJv0xyB2qrbdyb/lAu
	rnUuB17M6tBxhxgC3fBchEX1SVvbaEVxCdEmUN9Zj6cWoATNX4dm5VxOwLVXZkB6zx80yUo3TPJ
	7+iT/Y4eqdkoTpHX5+0CiU4gYh9Yurs5N6p0DtKAi4JzWT/2VOoGkSZxDek048vlwuymkM+1HlG
	4thA323AUqoIF1lISadO5hRhKQ6u7F3dXQS4zRPpA4kjsQBg9aMGdjiRlzaOUi0a7k9WclgbqZB
	T4kaFy88bewRQb4KjP8/rITd5sDrHp8hbJDyP/NQIW1xfqvVSUfQMRfTnBLcwxq4OpiZ8iyokaH
	Zm+VFg1xbKLBt6kK5U5Qyy6fuFl4s+F5yotWybNBUD4SxfIBhEAt63s7SH5NDcsJmhKriOYJIu3
	csJkg2Ns5it+GBxx/N4q/te9R9iQshf5WE34eXv+iA0pZM2dH0VZOfHfMILoRuAVKTb76en6peX
	Nw=
X-Received: by 2002:a05:6830:348a:b0:862:c685:84bf with SMTP id 46e09a7af769-863f892762amr1483240a34.4.1796380155767;
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:52 -0700
Subject: [PATCH v10 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-7-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

