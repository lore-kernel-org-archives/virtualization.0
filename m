Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097401;
	b=bhpw/nOH64cRZ17fE1UbYmELw0N42HB5C24DcxgOmqBQjpHVaY3uA9dMHOcYzyGFwVlk
	 wyKatVe/VNdyb0PkrF5ZT6SpLCZWDr6nGohXA91+3sBA1/XKmyBU2rnvR1axMhjTWpzv7
	 a8fjSJO6bb0/KMLpMr2byC1WyXqHzuHa1irMCKZAQV8wFENX2sXC9mhjLPQ5W3RI1X7+v
	 wzDtLAZ1nhWTtECnCwPqcgnb/7MjQ80//YGRpHxOR2ngrxsLSaSWfnRx6aaulpCkVDbqe
	 iCQh1+jui8iBj9l4K86UPDJeh/5Xq1JDg7lOsPih60RPNaFNV22lB9S5c1kSMF3thKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
	b=Ova60z8/e0gndaXQ0Cz2iob9+RdhkkVUpWy49abCmDrh2AEZxxS6+ps58bJo5u8YWloa
	 cT3e9+i0aHJY7oKzEhZ1yKfHXS2ZK2MY2PJnsHSxR/Uss9bk8zKXOYWJyzCKTYjQWpS73
	 1FcwWdyq8+mLkQ62jjLiK1Zl3Mqn7wIP4g1zz6QafEyBBQ/D3Im5bU86olqVBLLsNFjXy
	 VsqeN935UzI+dy5r72ulhHSIsLWPYSrJXPRdzcDBvX6tPXrbm9iDvcmANMojXSn81XSq1
	 IUhiHJmn966aWoPY+jMquFwqs5SB/MbyekrTw90zvvXRHZVKbxjx02FcnM+AT1yWg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PyDa+X/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjvJH7Yh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F10606A321
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 07:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F10606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PyDa+X/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjvJH7Yh
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNrM3721856
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 07:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=; b=PyDa+X/h8Rm0OO13
	oiMzT3QP40yFsMZIul/VKLviGh8RfAiRO9VJGr3p82GKFyBbvV277Sym1uu1VOSi
	ECeZGS6kVlmzZMLVB4sSksFdtLbjCIRIFxP39VY3j8SHxHyWhZRzluIigfCgE13R
	1RxDZpREwRm7TJlb2t3x+pZwOWRYO1YulhiYoYxErpMsRXx1lEHiWpMD8Te0Wz7G
	Qw4OZY9/sLm4MNPeRzl6j1Y0tt1JzjWafOe8+Zemh6ZUzJ/am1gWJngZw3P9YYi8
	cDe02uSBHmo46drNWty8WBuaE9XAcjQWVCPj1va+vFRAj1JKpdthIGDYC6dZ8ljV
	qLKCcQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctt95-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 07:29:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb9ad93808so2611833a91.1
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 23:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097399; x=1798702199; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=JjvJH7YhKq42BgiekOH/mtOgSZppjN2JQEENSAZsy8PXRxEB0ki3Dr//YhJwcj/wP1
         hjteOfC5AGemY7lXFKFoM4/TWKBbR1OoCliYUQQxj4a12ea3I10/ZHz887JGV0AHH+ns
         HfEQ4k8RBVqm8HXdsfBmjWQMgrAPmBnetnVzbNfAElLN43dbCjFJXupjpdPvQc+R98lV
         AznSd9HRMTXxJC5enpccuXuAnAf5WnE1UwF5mQ0nsBHPsjumbhoHLagKW4u9pPpnt46n
         EHOh/jPsRmhg0cbNKRyxXXTlYc99PR5Zi0legQ3OXWbNPqyxKu0KWOdb/CcrcDwa070X
         87NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097399; x=1798702199;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=n4Mt3r0xf+Y1BRrgYYgEiIGtg3J/gjCEYkclSZjTQffbScRDQyVCcDj924VcgvkBL0
         IOZAdkrIcOtfrTX0y1vbdxVnkQ2rcadjSVq27xSEAGxRGHOeNhY8xjzsdxZIkYUQjzBb
         haunp7aF150YdRVU5eooKDElFLTMe5jg4uQQzR+OFQyWMJ13DURQ0v0PjaQO2wMBEC5q
         WAIpcnQnUctLNowvg5qcylfIU4ezQxAW1ptE2VOw9NiBPLs3goKKqn7A799unDFLROJy
         dicw+F13aEm6Ly0FusuFgoSt0RNvgC4YALksjJ6qFqVUuqlV8PDAB6zV0co99xu4UdrL
         uQUA==
X-Forwarded-Encrypted: i=1; AL+hErETkKcNd7FmzqxSeKymJFxuIDNOnt8Nx4wiYoKwSARoC//sfRkJ3vyn6UtPlQBritDFeMA//ZIyvlBA9LK5+A==@lists.linux.dev
X-Gm-Message-State: AB4q+uHZmk+lA7HFVi0jxhoEDaGM4dm5OPO4c2cN7ySujRD7zbJwoXH3
	ptxRxw5CMmJHXHRzDXffVzeLtCENuosG5Zqqfhv067W+RVFRjKXZOga07YgCIuiKvdO7Q4G2dT/
	Bh7xQ1nvSUAu99lYVfY1VwhpXpvx2KLKAg+1NbcY1A+MepFHzZdSNtApHy1XnpD8ZrMxekQ==
X-Gm-Gg: AZFdTZdcEzR9k61ncoRKNEbsJAtg9/BMxZehMBWI+kKLWAnnypNwBfp4/jBjkPcfQV1
	Pw0uzL6AzptPq9kaMTMhHKXBCd4FjaPRI8tJcmtxjq6UBpv7WwvynmugKIJCJvv8qThQ1t3ECCk
	pEXbXhrvkqdKeaeuPNxyjd1mbH5LsLW9C2sFrPP2ZjgG9SheHRu0y0V5ieLHbVq8CDV+i5/dhxp
	51T6lD/sxV1SNYOezcndbpF5GdwFg912RHQPn4D/Yt4Syo1HYvLZeXO40Svgm4YIzriPFuUQlIS
	BJ3rCb1CIv7Ra48W1+HqMOGEy7xSPT6AzWaEgnlBtIdG/k78tmIKNr2yIkvQ+oCw/Oletpb4u7+
	yNBugapwWcbuN4ju6aL2F4PP9o/QFPzswO9VH+SkHyO6k8djL3ynPScLkVT74Xloeik3M4xImSx
	IiAAycugiwpjDF+mC9dw==
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043766a91.7.1798097398570;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043739a91.7.1798097398001;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm26235788a91.15.2026.12.23.23.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:29:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <60bd539c-0d91-46e8-8ffa-a8ace7724ca9@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:59:52 +0530
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] virtio: Add Qualcomm VirtIO transport wrapper
To: Stjepan Poljak <stjepan.poljak@gmail.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Flemin Jose <flemin.jose@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, virtualization@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-jshekhar-qcom-virtio-dcp-v1-0-7b49bda74916@oss.qualcomm.com>
 <20261126-jshekhar-qcom-virtio-dcp-v1-3-7b49bda74916@oss.qualcomm.com>
 <awmAScxDZqR8GRy5@gmail.com>
Content-Language: en-US
In-Reply-To: <awmAScxDZqR8GRy5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX+g/P05tLnrTA
 9/rkp3fmVwGv9puhMNCZVCIzG30+oipb239XnunGEPrkHj1yVDhuUxMJp56EP2mMELo9wZh2C8x
 +PTUkW2Wfg6O43NEVMHTpV8FKDtdcFE=
X-Proofpoint-ORIG-GUID: Y7JKzQvt1sgTftQf5_biO2vs5dsPxAbI
X-Proofpoint-GUID: Y7JKzQvt1sgTftQf5_biO2vs5dsPxAbI
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cc9f7 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jyuMQ4daj0X3RMKbC5EA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX3otL0kCxuU/d
 b4eAEdNRlxLuWz23/2LgtYJzBdWvPXaA3kg3vRHMrHY7AgyofqL0Md/9Hi8gmci02YAy2YKFRFc
 S6jEulKGymuH//tBof4oIQf0/3eyuF36VCByOjRWXxNoJGdTbalNEbJhM+4fFxbHWTcl2X5ex3O
 7/TW0qkHRl0Jcx8hEFgL2n9IampViXCdH9vH41SqXgh6MV+o9MWV/+SN1dwT25RYvCGJCLctFEG
 BVZa3Ylnashw3CeASpF4FzLRlOJTMqex9TnkSYvdfEb+v/G3mc+SWH4K1iWYNkjbIrXzM6Nx23r
 akwoxrPYf9BpD8Upqvqxr4j3JxEFEnhKS0vVpc6V+qthlCPW48rr03ErZ3VT6cd1ytaw/ucEmDZ
 KwIpenAuaFC71rcayqFLt1hDLfMeYGfDaZjKff8nCLb1LC9MJEaTD0ysAI6qaADFobEBDONDYjr
 xIx3GiAhvR+hA9Ls/dA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240029


On 27-11-2026 18:50, Stjepan Poljak wrote:
> On Thu, Nov 26, 2026 at 11:54:01AM +0530, Jayant Shekhar wrote:
> [...]
>> +static int dcp_virtio_transport_suspend(struct device *dev)
>> +{
> [...]
>> +	ret = virtio_device_freeze(&transport->mmio.vdev);
> [...]
>> +	ret = dcp_ipcc_enable_irq_wake(&transport->ipcc);
> [...]
>> +	ret = dcp_ipcc_send_power_notify(&transport->ipcc);
> Hi Jayant,
>
> I've been trying to review this patch and got a bit confused by the
> .suspend implementation. Why is the notify needed here?
>
> The rest of the code seems to imply that a power notify means "wake DCP if
> needed" (e.g. "It wakes DCP during power transitions" in virtio_qcom_dcp_ipcc.c),
> so how does that fit into .suspend? Does firmware treat the power notify here
> differently?
>
> [...]
>> +	complete(&ipcc->power_notify_done);
>> +	if (ipcc->resp_vq)
>> +		vring_interrupt(0, ipcc->resp_vq);
> As far as I could tell from your comments, rings from IPCC (separate from
> power notify) are needed when resp queues are ready. But why if we already
> have a virtio interrupt? I kind of assumed that this is what was meant in
> .suspend when you enable IRQ wake, that we may need it to wake the host,
> but while suspended the queues are already deleted and resp_vq is NULL?
> I think this also addresses the race Sashiko reported: this seems redundant
> or I don't understand this mechanism fully...


Thanks, moved away from custom transport in v4. 
https://lore.kernel.org/all/20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com/


>
> Thanks,
> Stjepan
