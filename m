Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480531;
	b=kaxxwKANzzmafvjKcD7LXDYemZoAmPrgmrWf6PJx1vd21ujOqbiKrvjnS6eK2Z0dVDCn
	 QQEGWSXmahU3HywHb7CCVwsRWrv2VBa7ucAWL2aJWrXhOXr46TevHJtt0pHqbFBxTc9Ts
	 1jEopwEgvbV1NS3gmGPlHMYWHH+XpfYwyHalq3DMcjr/SPqM1m/lrIOPBV+QIExnUNMw2
	 iVEMTTzsXHP5CJdZxkyMs7LCfrMy45MtTdl0JOx16h2KzHe6k6wuAs6B8HgBBtFiPPtqj
	 aq+F28hOdFH/DDgJ98XJpuzSc70BCkvLu/My22jzNe5IsVBOGUA4jehBt+Vumdcam4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1NPohxHjd2TKzsQs0vZjz/TxzUvGqETsFEUxoeoTec=;
	b=nbkyHpZtxZ1P7bDaKZF1zgxOoaWXGrBpGKCNOUmie+yYihXUvq0xhn3ghFHxooPnTr3i
	 IgJm/WrrlPgwH3m7Ktvl0yEVmxQjnLd3y5Nmzt67IZBRnrzE1G9+llBtXtf4cCAsVucZx
	 DcOEUosjzSu3ckiTW5nZvEkGaWCVE13O6waOZFWMaSyZoTZtNYhi965C3ciqOxBhFQUVV
	 KRD1fQwGYFzoKv/XpEum6Bqr/D+mf1ZYWK9FaGZKxYPmtGdsRWmHYdZL2Qio1O+ZqRM8Q
	 kiQ36oXi97me07PeDt+c/O9UWoa6xmpIguhRPFyMR6T5JxR7JclzfkkNZ7YIEvr4E1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0kb2m0m;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85EA606A31F
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 17:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0kb2m0m
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38d03109f4cso2936090eec.0
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 09:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480530; x=1799085330; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N1NPohxHjd2TKzsQs0vZjz/TxzUvGqETsFEUxoeoTec=;
        b=l0kb2m0mblINODbXxwJYedHiph8iL9M5IVLG5cRt3E8DN6pR5uyEwKB1/yaP0Y96Gd
         qtmb81GaqzwnEMPMuIUw4WsGPZZRberAWWLG6PYTrrB0L2ki5Eyz/xHxZziTk27VHxDM
         8f0Q+RJVCRAeWrnvX7xxdQCoIRH0Ewr/dcOGh3FccYjtvdJEWz+4njWyiaI+UZN1lnvq
         aOK4avHwb5h/BeSZrawwn30t08CCckr6/CWG7uzjxYoTBknbg4811vclN0byDMJqvDMx
         Zpka5QwbMCQy621WbhxMM0giW+610oSXxBjOxw6KC/6MUfYT7U5lKTAAd6IOc7fwGYD1
         s/qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480530; x=1799085330;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N1NPohxHjd2TKzsQs0vZjz/TxzUvGqETsFEUxoeoTec=;
        b=MEId4qMoiqV9mdxUSCfa2ptfLPJCZaLyR8qHcgf2FUkZxXCXI4/CgUcfzPXftLJNz1
         t3VTV493cd3afDCWw6K/8xoKMnTpsx5XQ9hEcUDuGxtrlneC4Bqnr9+lhOLtyyj6CKu5
         RKUV7N4i372tCh6e5DuETElOUnwdI/UD32Hg+oYJW+AFKAF7R+toXXWt8LOC/q18y9S5
         RZpHktWO0veEitWF46AWfP/YXX50FEnTEh610OCx6lDYqondxZOfCHF2cuEv3NiCVu1c
         jb1aEnYoX7rzg4obHB7lm0xG8ssbX55oQ/32lhxqYZtxmNSLvBcPAuQqZOiXqnP7hMTZ
         /HxQ==
X-Forwarded-Encrypted: i=1; AL+hErGkItGV52Tk6Lu1Il34UZuRcOwUISRbo1ebKpMbXmtzTdsIOKE65TwtKDqZ8HJuq3DqTzmeFjv/ifJoGg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGh4pHP6qEqYB5AF62Jc6lXRlR6mBKrjInvWpMGOSRO+Xsg2gAT
	EaQ8vvkLDHarHv1Zf0ri6ZU6294nk95IWDiPK5kyhktzQY8vmcWnIOb4
X-Gm-Gg: AZFdTZejLFts/gn+jTN7evqi+JLp96YKUdS0zz2ZahARIaGKA4bjuRvfHF91xYB2lP+
	8n+mn68rK6CTJNRSnf7idQTuHbdRjc0eV8aLKmhScQeRAjzEWRM+sH4Y6E5pTA/tK8hSZ4P8M4E
	1disY13ZJb0nLDzu5M/IHdFBjrdzlHbWJjQmAI24BtcTzwMy5m/Ic2kEek843kgaeyDrOqr66de
	k6fQO/2KyPR3lkM14cSIkJhdb1VVMm4rFvtZ+JxnBmPs457++yKPO3fQcThRBcNEYexB+Hjh1VX
	n1VepSa/7vzMPbjWvnUlCxaDmxm1gvRSqLp9jFH5snY3XECu/OGXoAWXqQwpMQVTnvVR3e69pRI
	PqA51whUcpgf37KYSJCZbfDH9TXW6WDBwV83FsJQSHJMx+j1ttR4kFfWhyy3yXmOQsvY3lCZFaI
	EO26evPiDDKWLDjQ4DOHk4lrY2ux7eKt5C3DCXiTF84OjLUjN/poibkuMpwTWwfzIiNfooLGwr4
	1GbClAXHlwrYcNltnHHw/w6deu4P5epNRsXApS6wvmUa0hTalHiQQbtZPmN1EpOJ527E4fY1lYo
	SsAUPar3bYS+zBeQ6thX4H9PLWDSKzSt2qABy2D+/Q1aRWUr6TvtlAJT0zsbB2wihBqVms5J1Ct
	+FXju6tlbwN4UVXEx+ISTnwHmzcjqvQNssrotYj/QDQgGg+uWJGA=
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr28344206eec.19.1798480529899;
        Mon, 28 Dec 2026 09:55:29 -0800 (PST)
Received: from nixos ([2804:3868:f3db:cf00:3a77:d53a:ba50:e837])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm26022937eec.19.2026.12.28.09.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:55:29 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Alexander Grec <alex092lap@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: A733 CPU CCU: one clock per CPU domain?
Date: Mon, 28 Dec 2026 14:55:13 -0300
Message-ID: <20261228175514.1004161-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAGb2v65MdDGf5_Tu-1_rjPk6F07_y+e=FH_jqQ9r6-hSeR5s-w@mail.gmail.com>
References: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com> <20261228094136.3743207-1-alex092lap@gmail.com> <CAGb2v67p-gYPt7zi2Q-DGFwnDrpFfjdpnirUEkeDjqh73w0bjQ@mail.gmail.com> <20261228124032.860183-1-vinicius.eduardo.pedrosa@gmail.com> <CAGb2v65MdDGf5_Tu-1_rjPk6F07_y+e=FH_jqQ9r6-hSeR5s-w@mail.gmail.com>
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

Hi Chen-Yu,

On Mon, Dec 28, 2026, Chen-Yu Tsai wrote:
> Our rule of thumb: if it's in the same register, it's the same clock;
> unless it has different outputs controlled within the same register,
> then you split the outputs out as separate gates (with possible dividers).
>
> And the P is just a configurable pre-divider. The sunxi-ng clk library
> has support for this. So it's simply one clock.

I did another test on the Cubie A7Z today.

With the A76s running from the 26 MHz oscillator, I changed P
from 0 to 1 and back to 0. Neither the dependent ADD loop nor
a separate workload on both cores showed any significant change
in throughput. I'd expect it to halve if P applied to that parent.

On the same cores running from their own PLL at 832 MHz, P=1
gave me about 416 MHz.

This looks similar to what Andre describes in his A523 v3,
where the divider is modelled separately despite sharing the
register with the mux.

Looking at ccu_mux.c, I see support for reading a variable
pre-divider per parent, but I couldn't find where it programs
the pre-divider on a rate change. Am I missing something?

Would you prefer extending that to handle P, or keeping the
divider separate as in the A523 v3?

> That just means the clock itself hasn't updated, but probably will once
> it starts running? If you want the clock to run while you configure it,
> then you should set the CLK_SET_RATE_UNGATE clk flag. And you should
> set the update bits in the sunxi-ng clk def as well, since it has the
> update bit feature.

Thanks, I'll use CLK_SET_RATE_UNGATE and update_bits, and try
starting the PLL at probe time as in the A523 v3.

Thanks,
Vinicius
