Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482762;
	b=y+sVezk/pzwBt0oUim6WX5k4jldD7+oz5j0DcqrnQR2fE7FA2xFKDr90NONtnbhatvEE
	 3OgX94qMBHhLZWk/eCHngNOQJpJEJOlLG6fX2asgoj7uTfU9vMM+lZd0h0bc+N3AkRywI
	 J6PNtNw7amCr34fQ04hzYHKMfZIx/4X5PmqVejUZTz0VNe7/lDzypaTR5BWMHm5UX5iPb
	 Vm5NoJf+tK7vbj3fgeOhK0GR2wt6s7m0tm01U6eAbQoqKZxhFDU3Bh/7to4mgHVJk7hrt
	 uhIZlU7GBieb160KCA2ywNzLgvsvRV+qmLD7R+Psh5uEL7t+ONtx4kr8XTuGOo0rXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=96U5gydF0i+gAR3ndNIi+dM71fh1DVDRaRlr142KdN4=;
	b=q5vCXxxfODOAme8ireBE0YJw9d4hR55uFEWk65aME3xZJ0IiTjuTWHzhfXaWkYgevS3Q
	 Z8LWlVzm7yNoGDqhjtBuj5nTNa3KiAz9puku9X6eI8+/M4/vTdAzg6ZMatgIUxidItVJd
	 2d/EHJ2wxWnDU81xykrhodJ0c6Jf9bF8i6g3Ywc0KatIwT9HOthb+vhInx6RqRqdgesrg
	 mfOZ60eYFMh9GwLHH/qinzE3CbncyCuUAyXm1sd7HoaCQMaDYTle3to8yxK1IIBjT8Mhs
	 p8JqAjrCz55vroSjeFnRspv3OYK54As5dvr7zlrBtXatLNiCzBDY05ykD9cvZzpOBxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWjQmvfh;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB9FB606A322
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 14:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB9FB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWjQmvfh
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso4447339c88.0
        for <linux-sunxi@lists.linux.dev>; Sat, 05 Dec 2026 06:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482761; x=1797087561; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=96U5gydF0i+gAR3ndNIi+dM71fh1DVDRaRlr142KdN4=;
        b=FWjQmvfh8Aaebn7rig75vOjPAKodtqAWP2d4WecEAvOV7EJSx2xCSXwm7U/owZxc7S
         l3EvSkKYoFN30urVgpptjabJhFDJbCpZSehaJzs+Yzc1GZO8+EZ8cWkwYG4N41wk5flj
         zj0cXwX8CKa1rTt083EZp8U24a6fQrJNoSlUV+yoVinGGaCG4HecWNjdFGRSaLMo7c2Q
         5pMWcvHZArJv6//lseISU956ULfqdUVKel8fmLip4SYOxMxNz/cjFlmmJtIupj2NP4pB
         Celr1w9CkCJDNdigJbKgiEwKx4IMnB0LkcSHjh+AdmklXYTDUB7wl6arSjvA+TlZEs55
         90Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482761; x=1797087561;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96U5gydF0i+gAR3ndNIi+dM71fh1DVDRaRlr142KdN4=;
        b=eUsNef9wyS7LULAXAuuCqKd8igGDBIB/Eaufz5Zs/XNKpTxJg3mW2n/flBqZuVTZzd
         uINqO/vMrzFXSdYq3523sXo0Mec+HH/40tCY83FA8Aqo1Piznz6ixlz3t1RzSNK35Uzp
         bXEYDF5MCVbjxH52w2zWVj/i89TZ+UeEAWcjkWUlV27bK+317x51wtdJas54SpwSmbdH
         XnmUsvPep/ZIIeu5rRp6Q/OsDVZE1kVVABbtTk7NKqwdWSnhn9BWNkJy6l3ElDh19Z8e
         ym+BVX64HmEMukexoF7Tl0FXDiPBrf+w5aUepE0vGgQGP+j7EQdaL+1IGKqhW/qfCg49
         TLwA==
X-Gm-Message-State: APuU4Z/GQngrEskWQqSlpySs7mqK4ijK7cXRKNk0Baw+/Zz+psto620O
	/Gy9+xC77WarDuR45ZMoT1nW6snWcluEHQzgYyHxkOVNAh/DiUxzN+f/
X-Gm-Gg: AZFdTZfTQaDz922KO6C1MrcUKUKjGVmN2YZq9A3Faup5ZhMVYRZj5ooLjjQkgdqzMNN
	C7PKZ8LDzNRxjnfTnqJXUIT8qMmGTMsq2mk7viqPNhF+eR+7WX8sfqQ8CW7052NAaRYAlyxAOP5
	sziOsVRJS42++eLzS6trPnjeN13Yvphv6ipYXIt9NbNswqMpdHVvBuF62OBKOaFXA2JFVEKYfrc
	/PHLInlVqioAgC3Cu0nJsUdQOWPFWNsH5K8oUK8lf32fAZE4Lnp/H2C3RtpmzAzrN//WQgWgpTI
	H8JY157IrOUmAU1ANxcu02xZEdsjt1o6a4gKCFwFHEixsjq1sdEO0y1Q5lgnk/S+HVdSFvJlJzn
	a+5a7WEdfR5TF9IhZ6f7dQLAvaljJ4BegycCky7/p+Bz8UTZWp0u7i4q5qwZ3aYhM8zOu9oERcU
	rgGhuSgtaCCVZ6+XfiVrqyTQQWVzHs4/SeAIwRL422BRWQkFsVhYm3pFIXPTvRC0dToavO/hUcZ
	x40CVBrwMLelkcPqfZHZ5pjce0Z2wGpVNSHzJUH0VCn6ybgSMuV+52E6zILAbUVJTGrSRgOc6uB
	fEgv3RGKpGcqdV9LiRD77IU0ebe+x5e9DCYBuDLweuDol+312L9oW0IOqoWjySPF3jg1zfhacWj
	HCBnasHwSqVz43dy5kDpp3dtnfpBNMfwUrxb7zB8XzxuBVJQ=
X-Received: by 2002:a05:701b:2715:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5d71129b3mr5157677c88.36.1796482760751;
        Sat, 05 Dec 2026 06:59:20 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:84f8:81e:db21:21ff])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm17627107c88.1.2026.12.05.06.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:59:20 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: linux-sunxi@lists.linux.dev
Subject: A733 CPU CCU: one clock per CPU domain?
Date: Sat,  5 Dec 2026 11:58:51 -0300
Message-ID: <20261205145853.1650883-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi Andre,

I'm working on the A733 CPU CCU, using your A523 CPU clock series as a
reference.

On my Cubie A7Z the A76 cores run from the 26 MHz oscillator with the
PLL disabled. Cold FEL, before SPL, shows the same register values.

My first attempt to enable the PLL failed because of how N behaves:
with the PLL off, writing N updates CTRL_STAT but CTRL still reads the
old value. The new factor only applies once the PLL is enabled and an
UPDATE is requested. With PLL, divider and mux as separate clocks, the
failure left the CCF prepare and enable counts inconsistent, with
warnings.

I then tried a single clock for the CPU domain, doing the PLL, divider
and mux sequence internally. That works on the board: both A76 cores
run at 416 MHz, the A55 and DSU clocks are unchanged, a dependent ADD
loop gives an estimated frequency of about 416 MHz on each core, and
there were no CCF warnings. One unit, light load only.

Before I go further with the driver: does a single clock per CPU
domain make sense to you for the A733, or would you keep the PLL,
divider and mux separate?

Thanks,
Vinicius
