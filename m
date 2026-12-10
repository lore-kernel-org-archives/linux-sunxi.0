Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925646;
	b=kQmgL9crbmjToYgsu3w3XZfrM3LVA/yFMw8Uu+chruxFK4x/rAwiBuV2nglgSZenNRdw
	 hXeOPa0FGSDNityKA56iKBKgJafbVYSeGAY06lKPBWtW3JIx8bLJR3i15wnZOK6yZ992g
	 mh1qxFXBPrr2alTByEYTeLBk+Gsqr/kci4O9yjdxiyxKd3A2zIqj0gxdBEX7D94Tj8dLs
	 ij9kXJlb86wOUzPYZU7+DhiyolbT1At0OP81YI9nxv+AesIqWqJnpJ8IrMw44Ec4sfLhc
	 VxsN+82nMHV99lixtOwhBa4JC3qqCdj71oA9Ops5Rv+b6sP9xfhv+iVC5Eeu4abXYYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
	b=0HLQ3ZdNQQxAfqk/ahMBmnh1rDpm3wEGI+HVnkxAxhWt0F5LqMH1++mMLbAw+Og8lSef
	 6DEf3ddOBbcEWsB8wB/RNZd+VOlvRuua0aORMASUpcMNSZzQF1ND8o8V3fxFPaEYRp6L2
	 1E73NrRUUCcJasCnpVrH0utFfdrvhu9s5FZoedX/iT8FL0sn8bk4ZoBV2b4JYh6FL/0F2
	 9Oci4naL8a+7gJrTPWWE0BQhlukBZXivFZXw3YZFXk/7fiBzxr9emZ+yMP+xpEBwWagDO
	 hpM1WHEOz6TimVRLuqnHvH4Vl8CybX17GstsRm1e3qMmsXJCEm2MqQS+a5tpKl9zpHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bbNqBHWy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F83OPGU7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CD5606A31D
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51CD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bbNqBHWy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F83OPGU7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAH0KsR4012926
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=; b=bbNqBHWy1Uvp2UjB
	GTxDznr+C1wDKqTNWZlfnbOaBOZVwpV4nt7OXxt9zHsx+DItL/RclVwsvQ/REUr0
	OkTd2R0r9ca1lwxzHRVx/y2hmn3J2kYlllvEIVb6o4EwQtGt5U5l9FYUqtLf+qdH
	wtRTPyqQmDnIHplIY4mglT/YdTfwfc004aQBTeVjdPN25Uinpy1CHBqxmuLvD3FE
	S/N1UTDm6ZC7er+flG4GTKFyibLBGyWRXRj/DvFYRMVD5RaWZteb53LrVc6SpS83
	QxU6k/r2+o4oJVXU6G/ZjxviFDvrb+wnAmC6DMMWtMAfJY8glDrZgV/Tkk9FOb8J
	Y48lNg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb394-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 18:00:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b890462b83so31866a91.3
        for <linux-sunxi@lists.linux.dev>; Thu, 10 Dec 2026 10:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925645; cv=none;
        d=google.com; s=arc-20260327;
        b=YKhLctZrACBW7y60W7i8/kANPL3veBKc1aM3v1+pGh4RyJVhF4skfxg19pxqqUSbTn
         8SGiHGMbqw+4O4RhdChO9ieo1x84RYgIl94QSntu4a3okcX+pKHIZ/+9BPLzdBTeNaHt
         FBe4AJ/JTJWIbCcAqUaxQXhmdRhpr02ZbfPNW43GsZMGQuRx7O9cvJ6zqvdFbyuKhXyy
         kY80ANjIy/Sf+W9US/XxHsTKifInburYZxJh0uaI8eM2evm1Bois3g6dSKforroXxWF8
         ppO1hTa3vKNR0AOKwKRTr1XyGRGNeIbIj8/g4f+8sdnwrmYl/syUvtBfg4uq1WBNmKeP
         6nWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        fh=yFO+BhQ3hSYfyRzPV7D4/tKE6W7Pf07YHQB1JalshrU=;
        b=ecwswKcotmFjOeZ3AMrqDEOcPWDnF/6x9amroH2cNcI7vu3N6x1IKPazawD+feq4dg
         w9NQ9RIdVjLsqcc017ZV7dYJnRWZb1zZRs91YMlx+KBE7zf+PurmBx2j2mTeLH2pB6Uf
         m6RY8XP96JdwNXrAPou6lAJUQtydfKdQ9yfvOYgkFIJBZU9ocwd1y89lSmgQ3fapr+6j
         INhgVVO+iAAkuUEZpBrFQShdX/iy7Vl87+wwg0bfSIi3zXQtRKMFKfOYK2K5lq0kdSVw
         vIDMroR2c3UD8c7OdAQGg1wH9qH/JbFzHqcdI+GaODelnpR+BCGg7Ciy8si59SNSddB7
         1Y4Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925645; x=1797530445; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        b=F83OPGU7wB9eiYm1k1GxAZAdpuyGYaKNmB3dVoKKxvC02rcFg/4PL4DydiofST4Bxb
         1zQGskY2BQ6z2merMztF2/V2dPW156185Tw6AWqUWmGw2nwF5ccKTLoZJBTsVcjq0ROT
         4wgP/pgTO6Mx3Gge0/2+81LAS85id+oY+GsopdkRSwqg3Jaql5fSkevoZ70D8Nt70ZtR
         xxSDs3ULGXaAXIIze9tLXOeIS1/n45hxWqEfjv4WeQdHGb5sG8T5ehT6U/XI0f/70TyG
         JZieMjaMxaVtxR/2TtgEr5h/LgKgapNF7YTOGVd55OBEyh4KZGuhJUYvm9MTTCKxD/mR
         IJMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925645; x=1797530445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        b=DFGc+AuwBKzzcNb82HJZ4iBZGuy94nCwOl/WnzXkOcnbjpVYicI/S4sfnzCW6UFi03
         CSpezdZICw2aNXkxsxhxXhglyIaAzVsok4bIruU2bDXZppw0oV4v49KWm28HXeAJGFYI
         yJ+X4k0CUu14n4nxVWBW1P14cacQExFbizFtVWAtLsHdeRcIYaKdPlGGLgFRS/2H9nKC
         63F613oduNkzI+2plDnCLnnDfQrLTyNHhKMdg9XEXXF68ePg+iWq50rioTdaw3yfCI+o
         QYLhOEig4xWn3PANM/jApdWxExXPJ491qEiBz50eChS79QEw4LQUQhHdAo0XWVf3172J
         Wd+g==
X-Forwarded-Encrypted: i=1; AL+hErFCmZcLBubTLUCWgTu3zqkDLiz6mtLCdLbLSMU4yknNDBJtrgaNVSAt4S+jylspEl1EPxxu0c5xDxY4KA==@lists.linux.dev
X-Gm-Message-State: AB4q+uECGE++80jbRKEUPEzI8BhJ8qIBrRW85ODOMnRgtgUXhsECX9qB
	gx5Q9LisxaUfHc1RikeC/0JmAJIQwR4kve7jK8Is0pWFVAGuO4LqK8lbYgvWc7UPoyo/DE78Pn7
	9T4LsgpkSTJdXjHsq4GWXJhAlSUqdnadqiDKXwNnivm5uyDVHT3o7XO9lni9qQIu9efWaSwl5RJ
	4CEZRbxt3gy+SHECqdH4adMw05m44XgY/RDbd480Dm
X-Gm-Gg: AZFdTZf7fdgVOzSxWzQwrWJncc0DFRkAdHAtjn/TxWGJkRpLbMV9mHY53jdjxZ5kO0I
	LuvoOr8kSn5aEOZUI7d4QdeXwU4R/+AbqRYSVE71Hgn9XVIQJ50HWNcXhz5hxKfF7aNDCZIXIEG
	HRRXBcwIH6vIVfRbTOTei9RhPy9D5fwFeYyfgUD1BdC0M=
X-Received: by 2002:a17:90a:2ca5:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3b895c9c73cmr2880314a91.42.1796925644521;
        Thu, 10 Dec 2026 10:00:44 -0800 (PST)
X-Received: by 2002:a17:90a:2ca5:b0:3b8:95c9:c467 with SMTP id
 98e67ed59e1d1-3b895c9c73cmr2880270a91.42.1796925643713; Thu, 10 Dec 2026
 10:00:43 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128110222.875356-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110222.875356-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:30 +0100
X-Gm-Features: Aa3M54pTUIDrOzAHBeVJ7VxA09vl_WDAfrJ3mYPP078HVNF1RoesPbg8NOE5zUk
Message-ID: <CAPx+jO9otLAbvSYUmAmVsCGLVQaNkqg0EBV8PHddxMdvm456tg@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
        samuel@sholland.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae8cd cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=4u3zqU_lj7E6APEg09oA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: lwsBar65L8fghTJ-h6y03UGhLmXghmLy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXyR5iPmpWJ7Vo
 rMaF6rZNTt39GI8tf9oUhKRf0xup8R64XJinVqIrOfNflqiBv48r7eon5H3SwYigTur27wfmuRn
 +XcH+12DHSVyPpgqLDyVJGcgYIQh94mWeHdC5Kv4R/VM48jFreG3amTPjvwsz75op8tOOMO3yhU
 Xize86jlP+MypGGi7j0fNwUAxsO9uy6p1tZhrS5Gmcoqu6bnf6ANSedJwPFxM0wdTLqxN/95nTn
 ft7WWSpZNjK407UBTXIO9/ec2Ic/u/uvYyA8c0yKV1JIWAbbmzOB158f//stzHS7AXg2J+5hBzT
 v5PLjK0JZHwhjWbx9Hmg5GwJ0fQ1IlsN0HPbHfyVSisDL9Kz/dfD3hiKQyheWietQLR71JKSw1i
 sntfFVVLpr2Bn3W6RgYDiWRB5NXOj13F6aKxNQaht5AqZFmUBPmsp+buGylmSsOwKKnxmsZOYkz
 2cVsMH1F/MrCZCdZLTQ==
X-Proofpoint-GUID: lwsBar65L8fghTJ-h6y03UGhLmXghmLy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX3LKgS2/MmZ46
 OTVj6L3O+zBjQNaI5nGsT3y162KDAddKHMvyFaRAN80r+X+0oBj1BvWAkkDGIq6RgodIeqMFu6E
 FS7nUNrYfvRv31xPMZlFaINr1ohHimM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The D1 PPU driver leaves its provider and power domains registered on
> module unload. Delete the provider and remove each domain that was
> initialized. Also unwind these domains if provider registration fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/sunxi/sun20i-ppu.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi=
/sun20i-ppu.c
> index 6af1dcad4a76..7a539e09f614 100644
> --- a/drivers/pmdomain/sunxi/sun20i-ppu.c
> +++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
> @@ -99,6 +99,19 @@ static int sun20i_ppu_pd_power_off(struct generic_pm_d=
omain *genpd)
>         return sun20i_ppu_pd_set_power(pd, false);
>  }
>
> +static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
> +{
> +       for (unsigned int i =3D 0; i < ppu->num_domains; i++)
> +               if (ppu->domains[i])
> +                       pm_genpd_remove(ppu->domains[i]);
> +}
> +
> +static void sun20i_ppu_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +       sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
> +}
> +
>  static int sun20i_ppu_probe(struct platform_device *pdev)
>  {
>         const struct sun20i_ppu_desc *desc;
> @@ -164,10 +177,12 @@ static int sun20i_ppu_probe(struct platform_device =
*pdev)
>         }
>
>         ret =3D of_genpd_add_provider_onecell(dev->of_node, ppu);
> -       if (ret)
> +       if (ret) {
>                 dev_warn(dev, "Failed to add provider: %d\n", ret);
> +               sun20i_ppu_remove_domains(ppu);
> +       }
>
> -       return 0;
> +       return ret;
>  }
>
>  static const char *const sun20i_d1_ppu_pd_names[] =3D {
> @@ -224,6 +239,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
>
>  static struct platform_driver sun20i_ppu_driver =3D {
>         .probe  =3D sun20i_ppu_probe,
> +       .remove =3D sun20i_ppu_remove,
>         .driver =3D {
>                 .name                   =3D "sun20i-ppu",
>                 .of_match_table         =3D sun20i_ppu_of_match,
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
