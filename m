Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131389;
	b=Py5sqPzNaOcVefGfIrGVBvua4wsBbMZCruh3SQy86CEPGhXjx9XNJAxm/PTi6HAV//zh
	 ALoywB5QxpG4ADP17x3JssSdJ+dCba6N+OPDQuy8xw+qD9kRS9O4Z/8aksEeeDP1o4NbQ
	 cWbPBtCTOgYeaEgxHX6ZAH64SKiCE5D1gfnx5RJQPaHkGLbZlTQrSLRcXPhaAcPrg9Gnx
	 GiTZF7gy0Sv8pIg68JPgeLT+EhvJnLEFiwZVNjqJaglrw8hN934JTYEektZ0BD0qQjukz
	 5tSc21XWzBTytSm+8ev1keQSt0ux3CtDkM2rXcbdgXmGzbnLxSlt7K5rJnslnSE2aCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=;
	b=XGdcKxN1YdIIrOXqj1xsE9eORM1rnZrLOMc8TPjrRIo0vV2Z23lq2uE6q3ycu88pbVd0
	 iIY9dInfYyI2gUYLFZ9O1k7nxBnhdNqXvAbOU+xTw5HK7h22Pa1h6rLje78kImQhJCqEp
	 5vGF1qgAA2qAdFXmmFWojxTw/YxH1z+3DYEAa0Vxtv6hgfoc1Qgc5Zg26YeL3rclBxkzl
	 pteNgczdLjkXjVokmr6DkD27kvjtO5Za4o2vpOROaIvPFJO1LZGuYUpm74/hUw9EWzRic
	 szOxPPTr1vXbay4pVcvCk5Z9sZ/EHRtScjNWTxTqUl2HCchDJO874/ezRZEi7/gEDvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ex3nPEjW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3hGYp9v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 170AD606A32D
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 13:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 170AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ex3nPEjW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A3hGYp9v
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2NN61444152
	for <virtualization@lists.linux.dev>; Tue, 1 Dec 2026 13:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=; b=ex3nPEjWtyuAfF3b
	77LP9ERfKhrjIEq/veHRjdZ+4/5wBTswNqUdBgSIdp/ZM2MUMlqwBoIRKwABUYHx
	hGyYNIcqWEqXG3qRvhpzWiGU9CYQsA/+bEIsQRC98MKqBCanWNHZl0cBWfXjQpL/
	SNRiwBCRBh1/uQmbIqBsFLxjVva48ip5hAyBZWx3fxyzo3YBaRq+UxzZ3vNsdd6c
	LyrB8yax1spQOF5bKh5J50uSsAtULIm2fz3UOM58qg5NiFZ8gv6Ym/wm4Kc+gVCE
	hdYmT3FIJXPJi2uvMSTQ65bnKs0h5kkoPUdTckCaBvUUERQdYPS8iaXfw3dPYefe
	DTje4A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg95h4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 13:23:00 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836c416b236so189399677b3.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 05:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131380; x=1796736180; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=;
        b=A3hGYp9v5f7J+5VdIkLRD6Q+7JMldNsbRUoEDk/+GlMv/Oxn1TLEHtzaar7o/5jRRT
         JqaKIQtB3yy0lcWuG4CGx8J1ElzG1l2NB/G3PJDhqFBcOgiQ/dLPGbOV/+doOPqUqvt3
         OLqb/FES/Nl1bJgN9u1vZGDPPD7/W5vDvtKmSUJXTUkuwj8iiIPsE9+nZBflrekpEiHV
         qhUpAdVGnuIUlY+LlYLVWYC0Opa8WLAF6CIfSotbw7gqZ1Hzhvfxs0Qdly37NquxpQaJ
         mcVaOM4HioLx4xqIAIn4mkYvB9HvUzueZQWsJAN1iV/l+jtNSsP6r+OeggB6/WHveeK5
         67bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131380; x=1796736180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvNQCoihsnu+c6HmIP8zvNHJrm0neoD11sZiZpWJBwA=;
        b=2MoyNJIUzPR4f3nElZt9KFc2iby30me3bvUtv+mtnNL1b9ge9FutNVH+yuyiqtZSZ/
         VJtJusqhye4OqlFERs8hs9gdTdZcLH0l6XnHB8M6Fp04Rnygu5XahkOWc+Rg96E8iWH9
         tQoXKKWm4/aOi50/Q6kPdSgQEP5VRD16LuhSvxrZfVSoVHnkhBIPG6cvTJWCcNzXgsjq
         BqKRzSurgHv4/sT4c1snmyb9QYpYNy5Iupt1FhkMzb7JGGwnzl4j8muuqmXhFJSOJJdi
         yjMJCeCzEPEDUhS/L4zvDvxA+qWK8KhZkXhipEm3iwY+0QxzfpoieiRtYuXevynIuQMV
         XJ5A==
X-Forwarded-Encrypted: i=1; AL+hErE/T5X0om9upAy78tf3YQKumFwJPkE9xX6Gojqi7ECGiQ7j0O+kd74Jjg6uxsx1HDsseSpH5dAruil/UF7duw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/q2m0LVqLFCVuwaXODSx0Qw8lGpHBePH+8bZrPjmLp6uppHRzX
	/cJsFQtY5OP/AHk4uv9TahmPa1tDbPSqfjJ2u415UpSW1cFOXd4V2GBAT1rSaxrzz2W0Ljkrloe
	E9X+V72TpIRzA3nrtUPVIUZu+EUKvF97ESMsFB5L+c5mzmDDXUmEqyVfG+qeKp7/NKoNV8g==
X-Gm-Gg: AZFdTZcDhfLI0TeFBg0sOL2fQgRVqftisZNq7buhYHM5DoTM3DccPYVtum0BBlU4Zw+
	ME/a7O0D1pOtuFWyTqQh5CU+5NQaIYfKIGWtTWwu0XmqsPmKrurAeunVvGH5SjMkzpJ+q+BzseE
	PUCCpgW5Ptg0cO0ZzL6zQeWbQgQrKa9aUSTsKyLueTPMpfyvrfLAevWgIRj5ZD2btdToBNCey8s
	y45aRfIhl4IojFvADQdkNhnfPcLqZlj+sgYeosifARQd6fQgD/P93JZTjXsai9k7R39SCu9FKkv
	010mTmpmhoJbHAZHHr/vRSGTD9HO3j4yElCfRtKknOsx6Pbh/urwdGPxqGi2ry6JKYel/4lVJ/Q
	uTWTXPjmfEu9GU61urspicewSJSJkbc0tOp4Ui5iRdEGMdmxJxpc8LeXAQ0isX12O1DaD1QXu1H
	ho
X-Received: by 2002:a05:690e:14c4:b0:67c:1c64:45f6 with SMTP id 956f58d0204a3-67df441f114mr14848004d50.67.1796131379744;
        Tue, 01 Dec 2026 05:22:59 -0800 (PST)
X-Received: by 2002:a05:690e:14c4:b0:67c:1c64:45f6 with SMTP id 956f58d0204a3-67df441f114mr14847994d50.67.1796131379375;
        Tue, 01 Dec 2026 05:22:59 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm68132563f8f.6.2026.12.01.05.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:22:58 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Viresh Kumar <vireshk@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Peng Fan <peng.fan@linux.dev>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, virtualization@lists.linux.dev,
        Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Date: Tue,  1 Dec 2026 14:22:56 +0100
Message-ID: <179613136802.25010.3446452315639368151.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: ikWAnp6Ui-JjwUCj5zSjh3NvpnSeDZUo
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0eca34 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=kJPpp23-W4PuzNBXwuMA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX88C+EFzf5WjW
 CG+l8Do//U8HVpCNpMDaqGKS/q+VFP7bvftoV1Zi3ExAvqRoqzWMF1fVEbNe9UxW6bdM3B9PAcT
 Mqp3okoTyYDgmsNUBN/5dKGw7wJ7jlT3Yh89P/r2SPqa0/raMOP/x9uav9zBX6K2/oY3WF9S5oU
 2CMpdEdSh6H5nEGRREB7qpZNECRHp3jQzfXlK26medRiyY7L85uUnL3CPCXGgMD+IEoaoGIlSGS
 t7+rp4nE6Q3IvngSbg9RurR+sMxE4t0Q1r8J7aGVHyxZam7VdWsdJjse2SMh06jyTIDP9ENMnqL
 cIVXSq5fShvkMDamqWFpO8CMPPtt8369f+AQmQzC9RGM6RzygByLWx793gF2IAAu/KcoWU56oXA
 Khv1g94wx9iqtgQty+mnRpxMDWguMEyy5peeOUg5A8lsPusHW8v+CawEIhfm/qR9UT/ca3exkrO
 M44dhjwsL61fIPsIIxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXyfoI5z/67gPY
 2HjL2J5F2b25/XB1DTlfsYeWnnUMjZYZHSOuTI2tv/qLtKn6P58dsK3iuzUyNEHO2OQhj97lpho
 ve84G8mvrpzzS/MPj6MeVXBZCfFfOHs=
X-Proofpoint-GUID: ikWAnp6Ui-JjwUCj5zSjh3NvpnSeDZUo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053


On Tue, 01 Dec 2026 13:21:46 +0800, Peng Fan wrote:
> Use the scope-based cleanup API to replace the manual lock/unlock pairs
> and the goto-based error paths:
> 
>  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
>    whole function and scoped_guard(mutex) covers the virtqueue add/kick
>    section, so the error paths can return directly instead of jumping
>    to an unlock label.
>  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
>    around the disabled/masked/queue_pending updates.
>  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
>    guard(raw_spinlock) with direct returns, dropping the 'ignore'
>    variable and the unlock label.
>  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
>    raw_spinlock_irqsave class.
> 
> [...]

Applied, thanks!

[1/1] gpio: virtio: simplify with cleanup API
      https://git.kernel.org/brgl/c/b07cca0071f050fddaec1d0ebef652eba6263934

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
