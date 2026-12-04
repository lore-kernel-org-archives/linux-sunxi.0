Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380448;
	b=Nd9OjaPJXxb2A12OxwfQjHNXCZ3IID3a52TDJitepZr0xcw/LSNSCWrcUL2GzgVcN2Qf
	 LOigineWpZgfpVVLieMOF6o64+l8Rux1car10rYi8oLLoXGFzekmoMwSRUZaPpREb+27E
	 +d2Rr1+IWQFuXUxZx368fccgRkshX924hp3cZO233qt5BduPwLRXAwiCQEiHUBTVHD8Dl
	 oyDe2vj/PtjPF2Ug+5gnxjLiQL6uOyoRcOlS/4sS5Ew5j+3JdfzYZID9jU03Ce4XckcAw
	 s4aHtCmKRIpSsyqsDs2WhtpBMZEiba++umMaUyNcyggaIwmWWQ7CyeeH6Y2zT5YGECg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
	b=awt5YhGoqKjDATlz4SOwD+AuODls881h89OnZUQMWC9JP/HVFY2ZBTHBeCWhDPiijBEX
	 4ntftebRwEJHZEg1pZKgqiA21HGsw5PIIxFk1cGeR4TjnsOQhysQV1xuFmHZEFykQX598
	 /jdsHmUTc/NZ/zUdEHLLXzCwueWtoSsX8OiaRDkc30RweVah8KgO3ZxPDw3kHwQxCdUAn
	 6PRDzGGmyBlrVEBEVqEICpMAIhNfH4pG0jqOlQUIFY8+rjavVrE2YyQGEee/47HrCA/1U
	 CSTs0YKmbs+YPvql5V6OOAFkITMf6WFCkYjHe+PV7Runa4MxE6IzCwhwvsV/KOgB8gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4FNlFAl;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D5A606A68B
	for <linux-sunxi@lists.linux.dev>; Fri,  4 Dec 2026 10:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D5A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4FNlFAl
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1815202eec.0
        for <linux-sunxi@lists.linux.dev>; Fri, 04 Dec 2026 02:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380445; x=1796985245; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=J4FNlFAlG4sF3gDvYKBhx+xPiwIwGBI86mzao7cZ+WvrEp88jgp39exZEDdml8smEN
         VBm0o4aZ96GmnxtyuUDdeY8zZ37sk8z1uzJaE+IrbXt8CI454OoYGPslmTAN6w3wzDyy
         8/ifULkxGfel3tuKscwRKrXUxfxdse+98pByM9974j8yidKFcI3iSZ58CcVnh0MZU0md
         minTKyDMEKHEasZpFtQuiwP3vn01+jRmcBx/t8ZdeYx4zy2hlvhvv4Vw/qYRBJisEFX/
         rwSWIjnagGhalt/sDlxTd1HFiXRqOxXuYobJjwZsI88TSidHDRHb0BMQrWEw5KN8e8lr
         RHiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380445; x=1796985245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=VYQMxwAK7Lgo3NsKa9m/ynhEmdGGHY7ajaiaFec/ycy4LP4k4oeY8vIKDJsBdDiMsc
         Auo56lpbentMTj0T3+4QMYBuLNECXcrj2pHcujTo27CedLy0JFs3Er1BB9Suhy4xHrrd
         mOGSJncQA60dBPxBUCA/UWbzLJZNfX3MPvspfR/LLfs+f8SJFH6aEvVuXmz4ddZJmqoq
         ytuyXgzVt1j2YBMr3KP0PPRYWu2JOtAm3/vSVRb9MVkq84hKvxkD+DyBvBxcaMlhtfaI
         9u4I8Tf4EWB6Jx31NI7vLKTcd01Xj/8TWRR+tWu0dqBImK1L5b+sGDrO5soqvKiYoaiJ
         jiSQ==
X-Forwarded-Encrypted: i=1; AL+hErG7jV8WZxO4Ry2Eo1GbayKTPWnLwJaDW8Eb1jYG8ulIU0tamu0iRKZ8Ri45LPv94wearqWB73vrWOW3og==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ZIxwhypPkXwnnjI2bmVKOhrLd0RtMAj5DYmVxdZdp+oU3b2Y/
	p9QXf55Ej1s9nfi2AkE7rR1JQ0FhuNLR3yz9VahmdJjbPEXZVUkZZa0y
X-Gm-Gg: AZFdTZeoq0zw/Ig2wKASxA1qQl6KXDimWPO/85rw9+ImjaI8Olwn7Bq93cCQLG5kI6i
	NSavFGpT+G91I6BMhBrdunMEHeWgjwIN1v5CaYJ4wtq52kNUOSSRtKj89zqG+OIHhEFg96+JYrL
	QC9kXOhT6GtevmmTB6E8AxtKwGndroO+gfbGwMCU2QflgrA0mpB/34dn3jOJEnWfd97wSnftse8
	w8n6bQWM/jIZVrG29R9JNpBw1LI0xNgah5bDbiM88dznQsrPf9L7DmpwLyeSShx+MLFltB/muWe
	ZxRFJZxKxLyJiN+6QZgN3Y/iMDxoJxUYxuaduqdgiG4oNUYQcTsvpEDYoulvnDyPwz/yEHqSNZn
	/UxvKKLbOr9E/UJDkUzzsse/OfSvDfBjEMQzeIPoGEPrf8OLwPHw1r+IzRB+UYGABOW4DBJQqC4
	qqFfFQni3uqzUAeTJu8gBSDSa6a5r1oZvJw1rlRD5HnoTzpNaNYxD9u3GodDDsZoL/yjU6DPXPC
	72gu54shmuoE3t46TpvWFsKo1VHgrcNoxaWJ9Pyp2f+w0o18wvuWXVQnscyTiwZW7rVaf5/vr3u
	ihr/gsG4QzBsZQyke5Xvf5RpX+7z+5jeFc2OD3mfp0X3fExhgN56GkAYUTuTJaEo8I/MXBbUEQL
	J+yx40U3A0cqVP8piyVUyJV1z9qcNVHd/oNAUruYLS+rDdqxG
X-Received: by 2002:a05:7301:4717:b0:387:7d6:a91e with SMTP id 5a478bee46e88-387520d06e3mr1576082eec.6.1796380445317;
        Fri, 04 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:8d94:d81a:c8e8:49d9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm6995265eec.22.2026.12.04.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:34:04 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v7 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Fri,  4 Dec 2026 07:33:42 -0300
Message-ID: <20261204103348.59056-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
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

Hi Enzo,

On Thu, 3 Dec 2026 11:31:25 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> - Drop regulator-always-on from the fixed regulators and SWOUT2, add
>   the PF6 comment, use interrupts-extended and drop unused labels.

I booted the v7 A7Z DTB on my Cubie A7Z v1.11. The five patches applied
on sunxi/for-next e100b2aed274 and the DTB built with W=1 without
warnings.

The kernel was my lab one, v7.4-rc1 plus some of the A733
prerequisites and the EINT-mux fix, not the full dependency list from
the cover. The DTB also had a local 16 MiB BL31 reservation that isn't
in the patch.

- 8 CPUs up, AXP318W detected.
- PMU counting and overflow interrupts work on both core types: 200
  interrupts on A55 CPU0 and 276 on A76 CPU6.
- mmc0 at 50 MHz, 3.3 V, 4-bit. The partition sha256 matches my lab
  reference.
- SWOUT2 stays on through its consumers without always-on, and the
  unused rails get disabled in the regulator cleanup.
- The heartbeat LED blinks.

dtbs_check is clean with the bindings from AXP318W v9 3/5, IRQ-bank v4
2/3 and my UART v3 applied. I didn't repeat card hotplug or SD 1.8 V
switching on this version.

Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

Thanks,
Vinicius
