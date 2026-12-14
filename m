Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214237;
	b=N3EavCJWOxS/K/Y0fSM3k6BoIR/oRPMXntTyx1+/ebzvQDNrXtpSFIiljnT63nIKRI/4
	 9YYsn99/l+VGQGJ+JBxsJrqoZ62laTaRypJ2M1yWU1dS0Dmey05oV9BhCWoOLXrPxhuE/
	 Z82+KLGDF2uHe5v7E2g3O+ncQObvN2a+DPFYEm2hr66lmNEfo+aNL/sLd8lyiYroke6ID
	 LpAdjDYyucObGepKXBhNfKhHkNnSX4DSLkygHQiATGTLLbRYzaYFE+100YbTkpP20r0id
	 NyOOHhM2vCraI/3yg9UR+nVPd91lMRBXVVJ3p0Uvaqiw4Y1CYSd8UFA3uoD0KhN7NLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
	b=su517xOtLw+5/G1t8ryhbfG/b+yUfpsDfPiZgrTrcYHZubMT3fXjkhK28KSeB2B5uPDD
	 +jigZmIl8cWFhPGH7ra/D+nAkkd2INSxfc2GKrHXq/R4OQM16H8OMR+D4+81RyK1MMjvm
	 Qmu8Iztis7oNFhAmfKIonRFXtepGIpno7sQoePvAoXOentYMM6+9+6qqlTb6pDzrlLhub
	 9H2qSW2qFgZQjAEZlJI3PaHCLt/PYoPEl7Qv9CLMitR170RPd0JgvVU7yh337ky0oWBdA
	 GCl5XM5wXb1QxG1fqfEDakv/o4L6BcjZa7i1bu741rjlx+MUEcLyKMkGiozOqGFzPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccx1bw9C;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A9A606A32E
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 02:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A9A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ccx1bw9C
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4bd734cf350so1467113fac.1
        for <linux-sunxi@lists.linux.dev>; Sun, 13 Dec 2026 18:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214236; x=1797819036; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=ccx1bw9CoTa+zRV482ICWs8fSy2g/+96zJ8tq38vXYWUIXJISkABA40KPyidr4vyvf
         57QvJeU9CFec87wsYfarfXjtNOcRlf7Nfw6/lrn2fcAf+w6KwXffu+UMxqMG4cCW4Y0/
         6cKcj0BZkL0YiJnjoT+lugR7PxENPGtWIxeyMY1+keGXH4Ih57Q+kxf26Hl6R7jKX/87
         4U5ZsPdb2QdoZ/JgJDyJAf0+bISbut5G2HgbqPPB0e8EsYe+Q1bTkAGyEn2sD4DTKpBY
         tADYLOaUQ5EsTyIu8eEE/op0DbTt5nhaNFC/Ozq2di9Q2p1q86V+32IyjRuXk88Dbzyy
         lkHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214236; x=1797819036;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=skk2qQIfsiXhnwGPiIgCXJ8y7oshB4JpoIM4xRWWP7A=;
        b=Ks4fHVOzVn14hplx3vNFQ0KDb91Yq5H6qkEZmRK5/13vgAWSUSRIMNAD0gVFwmhNfY
         vON0vjCSYa3BrjY+3gV/n1kTQSXr9FF0e6gU1DcvH2aepQu8nrOfVvqiFMUSyrPnCZTc
         3z3oALkg/lsvHF5GA2Z7NZ+ILKRrzkV0ZUHnPyD+fPeR2b+NZJklpSRx9FcEvBHIC7kl
         jiJJAMYd6P+xtAGjkw//y5JEaOIxKVSrXUG7zAaPGrbXT657aGRRcHLKfn3aFj/waFXL
         sroQ72FLPBsfrCbnU9iPX0w3u21I1dKMVO0i5gxw+vGayGm2UYbWstefjp7ti9Co+bFQ
         vsmQ==
X-Forwarded-Encrypted: i=1; AL+hErG6rj8srK2VY+GBfLPrqffNv4qWis1RQZSyDgaBaVQJMmA/vEYDewN/SflQ3xOKHd88tmYnazvau1ULxg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8UyzbfD9ul34UmgR85xEdhSYXlkCcXUjxlW9R73kPiEbv7VqQT
	5BksI8vGHNSEtvpUgBEp26hs1B8Fh1Ji34g76DuWXDHNZzFieHT5nL+z
X-Gm-Gg: AZFdTZeP7SI2twJ96AqcpKMDQ18Fr3TGtvAtLpx3pIE2AOCTiRW8TYKy9rUxjpuEtvA
	xi17+3Mpt8s6OQzHCRWM3Bd4F1ynxpOxVk4dQ2DTlq40J5i3/JEgK4nBBu/rV0GO0h+gNyW5TAD
	hHYi4YqW/Lcka+PndudME/3FCXooFAWinv6v2EcNlkEgOxSl2/CMF7B3TjWcC3/gFJsGtOZ5ewB
	ZT9dSc9PkW/aYGNpc91sw4cGg2teYntU9BOJLDvWuLIP70RNNXnBy90H4q4X9rAAIq+wa213KJv
	yt6a/IlIUpZR4E35OxVZ0w2JhtgSKbSIbuDTDKdLlTJVHQkEXgZYHrYvRDG0oNaSIH2ti2I8UEr
	FrLun33pQzpSZ2dglqOjrhOFTnfYQf/U7HPC12+6Ts+/YJ6WTBtlwvG2Qdf4Gruk579hu5etGs/
	Pw5H0lPHAWNiXLxLdas1f/D1ot2tta7oIwfBWtEyjn/621x7/7Y7yfvUr6RE0J7S2VHsT4O2x9x
	4pzvKnswY2FmUY3MMaAzdTdH4NgeycR7oRbTplAfZoW39UA05vp8PjEDzbSK07gcuRIbns5MxTo
	S/d2JpLKclPkrLTAx3MqsctxF1SwtoPbnK1MS9bRWt9BJZBwyTsw5sb3/zVXayB3eJxfGKWDPfI
	EQjieUXXFmmrvMpcTLDZXAoJUvWlIOg==
X-Received: by 2002:a05:6870:1b84:b0:4ad:5e50:9ab3 with SMTP id 586e51a60fabf-4fe2aa24442mr6033594fac.21.1797214236471;
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4149385fac.10.2026.12.13.18.10.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:36 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Anup Patel <anup@brainfault.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Beleswar Padhi <b-padhi@ti.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Huang Yiwei <quic_hyiwei@quicinc.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kumar Gutta <vnkgutta@codeaurora.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Raghavendra Rao Ananta <rananta@codeaurora.org>,
	Rahul Pathak <rahul@summations.net>,
	Rob Rice <rob.rice@broadcom.com>,
	Samuel Holland <samuel@sholland.org>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Thierry Reding <treding@nvidia.com>
Subject: Re: [PATCH v3 0/9] mailbox: Fix locking, lifetime, refcount, and bounds bugs
Date: Sun, 13 Dec 2026 21:10:32 -0500
Message-ID: <20261214021032.2367687-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213160241.3094679-1-lee@kernel.org>
References: <20261213160241.3094679-1-lee@kernel.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/9] mailbox: qcom-ipcc: Skip of_node_put() on phandle parse failure
      commit: 9cdb12c0225d
[2/9] mailbox: ti-msgmgr: Use unsigned IDs in ti_msgmgr_of_xlate()
      commit: 8fe25d747b31
[3/9] mailbox: riscv-sbi-mpxy: Validate shmem bounds in message send helpers
      commit: d4f6c94319de
[5/9] mailbox: qcom-ipcc: Remove IRQ domain via devm to avoid ISR use-after-free
      commit: fa59fd7d2997
[6/9] mailbox: sun6i-msgbox: Use devm for clock and controller registration
      commit: 88bdd31b74e7
[7/9] mailbox: sun6i-msgbox: Synchronise IRQ during channel shutdown
      commit: 41cdea157165
[8/9] mailbox: arm_mhu_db: Initialise channel registers before controller registration
      commit: 0621adb3ae25
[9/9] mailbox: ti-msgmgr: Return -EIO on queue error in ti_msgmgr_send_data()
      commit: 44e07978690b

Best regards,
Jassi
