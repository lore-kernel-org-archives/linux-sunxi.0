Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925662;
	b=VQgoOvraqYG0n6qigQ9EGbWB7WC5mFHsLGWJL2wwTYz+Izzj/1dJPYaMYn7wwvvQ/Igd
	 tYAR0hnzjHbUss3/Hy13EavxEwiRzw85M0IQG4C5Gb7l2RmXdIDk0Rnlpef6xR3F6mHT/
	 WhKSak3w922BJZkyx5M4En8xm7i1DnMw8QfxVEs4yEx0jFOEjn7poDWIr1qe4L4Ewj6jo
	 jumPUg2FkMcgNgZUxsrTJdU6d/q27I+lqXQoZ25rHai698zl5GKIPumS40KZtXY+cs4U0
	 gDq6uT2kOyg2AI6xinhxUW7h+k+i00YZQLnRXU9HA/YJRRt6ZdRlij30XiP8iNqWFrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925662;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
	b=wc05u6QknY5q7pWcpK4xzqfKYtWavvaQyXVSf8qgxpdC+Ov8WnC7EAXvdgDzVqhK+fE1
	 AkXI4et1IR7scq+xTVML4vo3svun2SmlMXHHpNzmjatALSZFqvS9yqaTyQnndF6CTtO/w
	 FR09mTenoVEVLGIl2mrZvB1A+LIVhOyOcv4acY03WiNbsW+RzM43LiAciOdrs8Rxzu+6F
	 HlB1SYGMbuIdz0NobnfXuIuj9nH/YlJlX7upygt4GXVqxhrNb0V/1seBccxxnDmf9JyoX
	 lDuyoiFwclBZgjRJd383pYBaCJ749ZzeFin8h/Fsl3jIxMlK0PyDuTauhNfVMsrwicQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9K26iBu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUMTjtMq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D942606A338
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D942606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9K26iBu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eUMTjtMq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGEvTI2396914
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=; b=T9K26iBuYDU8RTYh
	JR2jrlLvDrJjSyoa/qVTmWyGdCbcXVts7r40jeqKTbLguSmf1/6w1+7vETTKFixR
	oQH7ciuU30HvyR1GzhwO2g7PUsthFx3DNlU7XxSK5KSZ0s5dsWuxcqAWN7wUPH2C
	MOlli/bfmANhqMTGm5mHbGe2bl5hh9TWOBFdA+stAXl+cmXC14KsE2kd0bNRAHxa
	F9kfPx9HE1gHutyTqR8mDYdNlHoUPQWTghr4NcyBN9W4/DRF1onpU0ipd2K2Fxr0
	LIaf28riEdYPhGiE/8XcFqdv9kfPYrKZztO150xnus6N3YFPKqOuPpVkRdR8hmW7
	4bDInw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbc70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so34038175ad.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:00:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925658; cv=none;
        d=google.com; s=arc-20260327;
        b=LfmvQslbeBa0rEY1c3t9n9mQFRetN9oF+ZWPoQ23Ua9c9SBVx6R6CH883wLNihB7zs
         2dm2LnsD5+JtBDk7OcuiDDueUh5EyOVYl/q5CLfq5twWjTDnoEQKbcxNg9fFWcy8QDtS
         xZ2EAmKNyggDBMmM4tjYnfl7/Aqg95/ycMyVAty75n0efBvhA9pNvjPriCWBwiko5bXM
         qVJWBiwHkh1DwCBoUjQHeam4yU3RJxneIOz4SXMTcbGHv2ZPJFTx6eL2FGW1cCHgw4az
         VSPEWhZ7Z8x0oR1c/ew9JjO9aG4DmwYCAdlMHqB7maypY8TbOIFvE6p064484p5aE0EN
         hQAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        fh=2L+pb4FRqMw6hq52LJlrTptisj70SaHiasI9x9jNEe0=;
        b=qsb3g+/1J5KqZ89afnQZ0dEGafmSm0UUkKRQ8Jmx82iAi8+iMz+U4Uk6+keiBKn7nN
         aWeAyqCLN3f6ii068QYps73APkM4nJ2qP/Esi+2cLrLpKCl40WGp6C8UmRrh9mxmKqpk
         Sy2bjKOmISg/7bf2CSnTFDXY0Hw9YT79Za4xdSJeNw7DKAgYUg1Sfw/4IMktDuj0fhgc
         6l1k+PqqvoeZgccPDePssFavyH7RYWPz9QcRLwWaD+EZxhfDEhFXDBVcOtewyH3O1/sC
         V0iumzW63U8N+GHzHuRWVbkYTPVMbEPpisM+IaqXiQnFRJ7SJfsI3OZ+trIWgwf/2XBa
         /ckA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925658; x=1797530458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        b=eUMTjtMqXM1UOgQfBfwJQh5Xle0X0DeySyM8z/d3ECynmSBPgt2+7sHA5xVO3daUbh
         dQhLR/frlDR6OSRFnzjye2/T15c5gOZaRnF5CEVJBqIEJvAFRG2l14Wx6eeu0hzvsTNw
         Ie6EbX3pDy0ajFjCWgVmhaPuiM1+3ZZAXqroqZB2WTmmBwGJc8YkBQn80XRVnpFDrt6W
         UhEpIj1kCRuqx06YwGYfcYIuZODHS1488kAzH2ZKUSFqq6B5xz2J8r103nxnJ31HWtV2
         Zz/hUy3imn8MFFJWfYExICSgHGXXqQ7T2zf1cKFCXVI3JrQE98Q2s0YWtTn3lAn0v1fn
         C7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925658; x=1797530458;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=beKPb8jY6v0cW25EzZsxrwUMhzdEraH7N+0fKkDSO3o=;
        b=SIhUSHdCXNc+LkZtFnVJLXUZ5nZJyjnaMLToQpGL4j59JIikM0dvVqTegC4DrZ0EA1
         d+VyYeQ9QDhYmoT7tIU9JOXRvl/wHyfdvzzQQnacbw50QPdkJ1oiq1+lGaiUKrtyjW9b
         /xFg/A3fTcyZK6LnqVtL+uF6xJaaKlfF/wEUlFAYjOANLVVRRBWrzeMFRCHJ47K9bLPm
         P0g9ElpkGKNahDKp372xjT+yyzPiIAxnYGPL5OrPRM/JNkeGO6diFyXa5phDZnuOi6QP
         tIgRI/yKAnvcnjAqGCkSagunftDsopnf+R4HHEkFmqfVsi7Vum+Y5cJ7G5GB1nH3WDTB
         EkOg==
X-Forwarded-Encrypted: i=1; AL+hErEpKloLCtjO4g7iLAXIBkRgfe2jRB8kIxlQGBFNuLvEyqWMhJzf+vNJ2ODWIW4r1S8sKMGHXy35aa54TA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGB7ULAwqLgqxLLOSb6w2qHxP3QQ6XRR3gcsn9AXO1kPd4CpWVV
	gtKN7LGDaCxZTt+xC9oMZHh4E6cxuH41NbXgez5whu4rEmJU6QtZPym1koGMfoNbdsN5YoqE2yW
	3oCuEJsMmWy8SpjX95qclDhsBGqlDA+K8CFwuwbzyC7xXkAmhnTwQEn7T5qw9iKGGnpVXaBaDa2
	CdQbkugvyDdP6TFzhNiu/EvxA8Gp2hfRYhAL1QRp6B
X-Gm-Gg: AZFdTZempBUKoxRSH5sQMk6NXJOd4168vhCXJMxPN4ryVU29DPaH2bp9rP976yT+gCT
	N9q9fwTJ/B7Rn/d5T/pm2WcVLnDeqjYG+JPjLosHiPHpWhFgLq250298cxeYfzxenL6DxcRJrrb
	VfMZ2CFMhzcjoyu0cNBCMQlzqUAqakox4PVtQX1TZT0qwbrFGm+xjs5ALGOw==
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f47b58ad0fmr1902195ad.3.1796925658294;
        Thu, 10 Dec 2026 10:00:58 -0800 (PST)
X-Received: by 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id
 d9443c01a7336-2f47b58ad0fmr1901755ad.3.1796925657808; Thu, 10 Dec 2026
 10:00:57 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261127080625.1982574-1-alastair@d-silva.org>
In-Reply-To: <20261127080625.1982574-1-alastair@d-silva.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:44 +0100
X-Gm-Features: Aa3M54opNR8rRFclvGpDPY31RguyvdGmHak88vjL3SNaxm09OybMAZp87xvJYxM
Message-ID: <CAPx+jO-0WPKJdSdvXGcn_9vCtCnNXE7aCACyGGcSKQzua+SQFw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
To: "Alastair D'Silva" <alastair@d-silva.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXwjMdjthbyLzb
 5nR/YjYDMsBCUUvQ6fTDMti/veS/YZ0utzKN0y8XnL880Lxt0Yo1hDuBAy4Ky0yOllGKz/0d+pi
 lUFoPuJdwJUCdxflyxcF1EPDiQX6GCicYHnVF4b07xpQ4DeZN5yVW4w3gdK2GvhC5TFfKQySE7S
 sk6Oc7kP+Njp48md7/6epZa/uLwdfqgB4b+qUaI4TpdiXib4njsh7+sCncHw6Zygp6xlamlrwmv
 ztwqIuPYItC2l14lED5d7sY03aPXeFMPOyyuMielKvisjOqeMAsNy1H9HS7D0ccawRkoNnPzU3E
 M65H9WzBX9MBsxvy9erlDKwhYVi1gDPoYw+lTfuVOxSea1GFs+73JZWvY5JYxDd8dmxSrh/kgR8
 ixWgxynSjnUmSGkrgKltfQqY2nldyLjbiUBdGkTDNef+HKkVoOpjkxtTJ6KtG/4xIL5uf7HE7x4
 OKQv7vcCIy1Ier+qgpg==
X-Proofpoint-ORIG-GUID: 8FFexDVuJllroy9tDoNTFajSW-PauLQP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/zIDhDeV7lhs
 2WqWpQ4TkcfcaZ0bH194nl/GumbXbuyQAHwcMeMHM2vKhINzI7RoZvEYqQKUSkuqigE8ueHVEVt
 wukNpf0OnMLqbsVomYVXI9/RFOghcV8=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ae8db cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=kA6JbDqgAAAA:8 a=6-Wdi-41rgYYN34n_oMA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=bBOWYmWi5BjVhS_kLNXU:22
X-Proofpoint-GUID: 8FFexDVuJllroy9tDoNTFajSW-PauLQP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Nov 27, 2026 at 9:06=E2=80=AFAM Alastair D'Silva <alastair@d-silva.=
org> wrote:
>
> sunxi_pck600_pd_set_power() dereferences pd->pck->dev on timeout.
> sunxi_pck600_probe() never sets pd->pck, causing a NULL dereference.
>
> Assign pd->pck =3D pck during probe.
>
> Fixes: 76e4310115ca ("pmdomain: sunxi: add driver for Allwinner A523's PC=
K-600 power controller")
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/sunxi/sun55i-pck600.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/su=
nxi/sun55i-pck600.c
> index 81c3b18a38a4..46632278b8f4 100644
> --- a/drivers/pmdomain/sunxi/sun55i-pck600.c
> +++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
> @@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device =
*pdev)
>                 pd->genpd.power_off =3D sunxi_pck600_power_off;
>                 pd->genpd.power_on =3D sunxi_pck600_power_on;
>                 pd->genpd.flags =3D pd_desc->flags;
> +               pd->pck =3D pck;
>                 pd->base =3D base + PPU_REG_SIZE * i;
>
>                 sunxi_pck600_pd_setup(pd, desc);
> --
> 2.53.0
>
