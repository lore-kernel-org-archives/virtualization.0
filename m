Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616178;
	b=oSiag70DmnJOBlYWLJtBpWbqwkVcOKkrN7BaYiaNtYyA82+ogoCQB8QxBZqnS4PvxIYD
	 vAWvIc56YXTPxVJ1/Dm9NjjWtVaFlSHkOMdleqmjB2+waD9tJBm0NRT3vnLRDv4c3zfEO
	 ZlrE5mBChRoAcx0bKYRXj5A7f+Iq50Yzd/93sc5azdb2jZMXZ0jkffelxXTYzsJeguHyo
	 Umg8CJVTi35qqqs9BtHXdktrKPmHViEb9s7LBegjuEsdtnbasPHwi2rvCAHGAs34icWZj
	 iY/BGl9w9EIRMmM7A+SVsl0cC6iZirij1054n0j/esVCb0MgeqsqRllrdDq5RNUc0DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=xkyGK3OMl0tx7J3Mv9hQr/0N+tf0ja37u7HpncWjdU9dUaSRF2yXWPksfymHIGwNK7w+
	 YKF3IfhYPFpon8CaMn7Hr8hlYzm5tGS/LgAqY2SQKq3lmlc5+ABjZJGFNR/6yBECnAyiF
	 3r1DOvIqmZrdk0V0T9MHAohZuH5uFHVEwx9e9SCVHPo4rQw3hrs8K1mYDVqPYMYGx4YpW
	 oiTeAc0RHxuegEiNzU7TItPXF3K0QACC1bdLLUzlGtI+6quy1t9TUWzdh4uNqREaUijfb
	 iQ/fk2ez81E8xAHEjpHL8/1l54xQ5PFuiLyvaps6reK3bcjb1Xd/e2xj2CSh0lA7X/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBSXjL7N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF7A606A33E
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 17:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CF7A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBSXjL7N
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu30b1661481
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve0e9b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2602092eec.1
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=NBSXjL7N8VyYlCzFc19805MDFlxfwN9WJlSIXFt56pqH0ZWppIybeSsxPTmISLOVhQ
         M1NF3PFDu016PoRNNRPu7xkZllFCq1c5Slg2jxKVke02e6tnR7WJ+2tXcfxDzXm7UwcC
         TNBgfKUlUSHSQR+vR+tGH9TXV1QikzYQyl9JRZ7KogEcg9weZDJ5nrcAvW8mvDqZkaZ1
         rxTv2riTovfv7GvaQjBYA1fFS8k7D3XRin2wLrr4P48dwK5LPZVoVUXNUwhHd9x8kFIw
         cLPZlKT0t9x6Qs6o2QLDZU3N1LY3X2CtuL6HUczldzU8zxggyrs+2K1gO4+yfS5BFcZG
         92Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=FtM02AdpZnv0Wft26eDhWT2P8mFsQkMd2p/v91QzMwu9qBX1I0o25lIEkFA5OeQDv7
         bX8azsT+pf5VAAs7piVUMHuJw4lxibFytfZdPV7TShaD+7UdYwhXLeWqaxniOhTFCvUB
         JtzQ+LJuoUOTKRRGhl14deewl2EH+Aog53BRv1ZgWvCsl5Dyck7x1+4pbkZQP9/4a74u
         9tfOIUdoYyvduYBFOFyy49hxTT7ySWip2NRnMBtwmHJuHLJZd4lmmq+Kz+03qBo77d7A
         N7BAzyMIrO61G++1hx+naOjO7m1BwRcCtSEadHkTeJf/2mKboy2aV5Nnv02NCjjmQmUq
         ycog==
X-Forwarded-Encrypted: i=1; AL+hErEPE+W+1knjZ6yjrtmaTJP2mtnpwWKghN/c24rrBZE9b6zr5G+bm5QK33Bg14rW4c7LwfYdBfL4Hfq4tQyIyw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHIVXMVh7BmhGOw3JdgMNn9kyLxyWuY640O0s0AAxVqETpd//rM
	muy6RSN5ymSe2TJLdXEaVBecWoMsup/1X40tzvRwyG1OO0PHDGRURxQ9PRXVSC3eE4pIZrN3/jc
	9YwzspdGjPY1ftIQlQh/KVUv6nA403HpW3EUbqtAc83Yq+w5fs/HCyVY8TM4UbjX5Er+TXg==
X-Gm-Gg: AZFdTZdPXFXB/627eV5j5Wol0XU58y5iJbA65fx0k8dwqR86sr3eDsBZqPuK23tGlw3
	HQg4AFzHc4OFeJldQ57v2btcF907wBWfqzqfYfmiCaOulMksbLXYbWe+txDVspoc7yv/018dSxw
	hzD6KJDgP0ZuV0bCMjJvCu+gtBOM5BNmRlBTqApk4AFIvWXaydiMMY9vStuOMD5EgQrkIX2b0Tv
	l0KwWQilPZlO0abFt5taYLR4k3/7Rpe8xtCt5lWZIqL+1TY8AWNwBWjQmDTntk2DMm2i9Q4E1EV
	Xynd3C7ldiqzmIGiRT/F32wY1aY24sOuwujt2REPqI9qwiaMjVQtxpxNco8OPK3ECd4MJL6Y3zr
	3JqgaW4RZ5wzGAPXNITa0zi/hEymDDassItyiBeKpeItDyDA71IySJsqoy9IgY0RYQa3+hh6Knv
	SvvBWh6TRELSQtMGeSpHYtMmi5GXtn1ftqsA==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010656eec.28.1797616175937;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: kCV6VzbHmLJvS6rSOt8zI7_NszrJiaso
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX3rmVgwbbgnus
 jmGmBGVHMqhKidvTSZYrvYyqyRi4NbaOkpZcE4V0/CKP3tKd0Mxg128mYzraVf/nx3TA7EJAwCl
 /TFPzgvEj/Ep+8lx+orZkb0lLGex1VabE/EIbK9GhJu+AOzdESLUiUPSBkZS7zlzTDHgzHrICR5
 8Jho1q96kEA8ETPD3d8Q7O055icCzG/YwYna6WVwWPmn7cCp3IIfWQZbEtgZNUFteIjZ8mN0rtI
 WUwlwKLho62RGmIvpVdKI467CXVONw8sqJLETXzw0zHd9I/GavIBrCa0S3+mDc1RvSsNiNauf7Q
 wIQfDJOEANZr+NIYbTJQgL0w+zAP+qIDGg54Zti4mBA3ezINkXslKEUC+eedf5hb0fGfN62aKl0
 kRj8Dha+a3ANcI0xuiz2SVb8CRK70oy8//9V8ukQZgRlZP16r5a9gVbRkNCPbS0kccuWx80dYD0
 MT5YPQ7hCYsRzZONeNQ==
X-Proofpoint-ORIG-GUID: kCV6VzbHmLJvS6rSOt8zI7_NszrJiaso
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX9SJu8l7cRM3L
 XEs7YrFlsEAng6JIWSZ5Z6ZUeykSOfnayLa3B9/B03MuuOXryuqECPpqMw9gAOXEx3a6qKWshod
 FTyojM/wqLhdeb1IdX2S0oBZ31bjUyE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1011 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


