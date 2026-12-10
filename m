Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901361;
	b=JFw4ZZgmEjwML4SHs8O7X8Y6UnS9l5HFRtXYYfXlvnl0q4a7TMm9kZgNr66EjJz+Hnt+
	 PccPwlQe7b5/shyXAMLgc/+P0ebNsSqJb8SesPy83aVpwW37j3APt6rE4dmq9j7YkhRLT
	 WcZR4hOQvX9dzKozM4X79/iOR/Odd9BKb4i30UqnFnUpZ+6/YXLpf5hptggVoEid6T8P0
	 eyJIXLAbstNL4JtOtbQFl+65ZG/IBHJvVSWRUCVd739B9s7wO4drMhRNfHJlP8V6orBVs
	 AJb6cqsCSBIOEmB9EUsCapeVBt20rU5msEmLj4aSCm3fFR/zPBYss9uHWaapj3c4Jjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
	b=aUb/kCcwZAe+pab/beYEjJJefFY/jJHy1p0ljCAIBN8LKPPkbT2tGi6VoMAqFijnRsXi
	 3QzVid6HTO1cQHBHCQS6XnjcjSJ581ss2eFQsrX5BqTFv4lx5l/lUcohpa2wVTSL5akay
	 uor+EENEmpTpzYwu3A1is4NrQ6YuH64F/lxlZYdxL5YPAyp2mMfnwe0nL/KU2KVAX6FI1
	 LKFog7JrjHqwhKZtW68Y71YFK3XsuJZwnmaguzl3KHxe0zLzBmkCBFpFagLYbGsLZVaNX
	 WofqQ8mYV6Nm76NDDTipLgWDj4+mksr1CBVdgpPfx42yoWR7LGeJ2nwE3/lQ9Mp6Qyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MswsJxaY;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 331A4606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 11:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 331A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MswsJxaY
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3869f03af6aso947783eec.1
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 03:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901360; x=1797506160; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=MswsJxaYHiXvuIXM2KtdwG480NjUEW2TRYUxn5a9t79FXrxI/pUp5uAaFI4eZHe3t9
         gDU4MwP4R5TdhB7nYrPIEVQK8D7sdkbE0lBVteF4RLNb8ki0m/THYLKdFz23XiDN6Lq3
         p06829SrmWkICIhHdchzT4jsg7jDlY5x1mhnGO1xj0PQFvuzs2tvHEGktPHrXPxueZhQ
         ZlYsfYVqe2feLpCCRYh1LyRy9nEAp5oRxnxxcAmRoWowf6V4NJc8SoCYcvf9iLjPCto2
         QLu/PZ/XT3DSBNaisRT6a+Fry0XGsR6xYa+SmLrSZjv+fz0KEI5KMjzU/kzTtb7sJrSq
         oeUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901360; x=1797506160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=Ob070PZbAwJZFYU4T4gyo7cpzaFUfoppUV2/lLxkTzLEDdRL3zn2o8bqVAb9fWnn7+
         u6neiYYRk+nApt/YjiAcNg4xZ8cdAAwCDj+vhRjck1aATiz9Az3VeeW6SKLXaTz4Rn52
         CwcraWNXzZCjgYg62RcBPT5kHr2R2BKF1/ST321G/AhOk6vEVEGHcdtTFxTMxsaftH/q
         Bqjm30t4AtDl76G+QdFN1xaEfOFsQwXnQaGqiLJGjOEk8JAFQPHeX5Y5XUY8vnDmwAUH
         H0DVPGOnY4nrEh3uaCwbdalpIBmvcYZM2Qav8FfZD1grdRoEXyz8y7axvaO3WUqQkQs7
         5+gg==
X-Forwarded-Encrypted: i=1; AL+hErGraTzl33ALpY0pr/3qU+RxypMc+jUoMwrf7VOSNbabcgAD83Bz9aq/Ula2gAoTQ+fgRWZ3ia4JhFUGWQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGyflP+rQgo+K3ticZeLAxQ5vNKaMnQQK92eRc4hS6qDLgowT/x
	Q8NW5OlzcgTMzydiBP2cOc7r2kv9Q+2dh0ialM3YBF8fj1PIMZdpEUy1
X-Gm-Gg: AZFdTZc0GONq01LrFImAgiKKZYuLSYsoPtAjTgN9MNT6DsnNnKUos3rHHRyZcHOqpP8
	qOxm97SMAYQhsPjxieiRbxraVCahFCPHJCQcOL+ish+GwrvPT49vVTUcQIfCXxQeIgTU0CoeGB8
	3cuyoA+6ACgtFnjgxqDSYG8IU1itSPlQhw7iE4KBlyHresR3gZ0YuIGDgYriJfmdBt1BNtcunF8
	3A4OvwdK+WjwTl2qjvfvYKi1DUOARvfgCvxNVPAdXUyuBvBfD1PWBRP+7BrSBtLP/YCYDpbp3ke
	BcpccTN/kWdJQmPz7ZfiGYF7IarEjOpQPJv9KadkMdad46qz0crpnyr9mm0MxXxtmNOtwytK419
	PvTmmGF3EzPkv2BIYPvFNWR+GCYtTaog2aUTfXE5lUH9Ru12w9m0AoQJVSCB79dOvcSTEFo9y7I
	PqKOnN6TYxiWwFP0H7lhu6xo6zJ4tlwPuSY0ZutnaPnHERsIMa6F5rCfYLYod/G/iSsAxGxX5c/
	MolyZsTJQx+P2nwq7wsON8m0QE+QdW4wZukECf5hvJJ91rHL0keY7gWg5/Smizzlqc2V5CjycbO
	GAJg7vU9b2cFY+XO08A49mDJ1NqRW4Y3nadc/ySoADiiujKodF74lGJ9EKc3u7xgfChyLEKHlFQ
	jVzkpojvLx5BRv/5epJ+FBvRZW8KsaSmQuApjjGQX23pI6KgX
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr3500748eec.11.1796901360005;
        Thu, 10 Dec 2026 03:16:00 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm17449177eec.25.2026.12.10.03.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:15:59 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Thu, 10 Dec 2026 08:15:41 -0300
Message-ID: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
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

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

As I said in my reply to Krzysztof, I've prepared a v4 of the
binding without the D1 fallback. This compatible is already what it
needs, so please don't add the fallback I asked for earlier. The
three clocks are fine as they are.

I checked the A7Z and A7S DTBs against the revised USB PHY binding,
on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
This was a host check only.

The bus clock part of the binding follows your 1/9 and is
unchanged, so I've kept your Co-developed-by and Signed-off-by.

Separately, dtc warns about the four EHCI/OHCI nodes when building
the DTBs:

> +			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;

    Warning (interrupts_property): size is (16), expected multiple of 12

They have four interrupt cells, while the GIC has
#interrupt-cells = <3>. Could you check them?

Thanks,
Vinicius
