Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043073;
	b=QMH8ubHerpk/lMi0vUjk9vQo21MsDoSYogckB+yDZX8+Ht7Jl3rBcBjUq83Q/ApRbijP
	 4kfJKx/3RZG33nigQ+VcmfNvslopwFLiMeA+L+UvorHtpj6MDcr0kSBCGxtPKx1yn0xHC
	 frApIQsJP3ZN0F1Ez1AintJVzC33XKIj0HPriP32xXvbOOdYavbzhLKeJRCsyAjWYlrI5
	 Q295HNUqd/q3U62x5LVfTShiD2hJyUDw5OZc+zmbgeSViMoP9IqbdeglHKvzJk7F/8O1f
	 1oZGi/2E4p7xIJmnnsQJIFqllLY8sTPppvDElg37uGOdzBYDp6ccFSkyFi6fFIw2nbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=536uynw1y6RQbWWyCSj3jN4Z0zAcqDLBbAzsRxGPFVk=;
	b=BWYzFo36BnkSVLZky40Ayq0jcJTM2Xvf5FaqtdDGKuLN0Q92oEvJ7VzC35xGDqKTg/wJ
	 UYWeEkt0TY+yWth3ubWekLcqKFkpYMS9AoAi+NrD7MxG7IYh3PznQ2o2npc8K79h/iLuA
	 UFq0ym5jVOXzB6W8WAjKSFvBHuFSTLrmxXDGOdxmUy2/oHrjiTXI1q3tN4x91L0Y79IL4
	 7Lw8RvlKxXH/xmIC/wJF0zob8qN0wqmBAGz+2WzTSvpy7nm/oBS5K6/JsPkR0L784/NV5
	 XjEubtabh9TkPBpLea+0pnhERc2+FYzy3zubUnSXft8pEUFXz43nJ4v7A1dfOdxP9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EVJpjn1l;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DEA5606A31C
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DEA5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=EVJpjn1l
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Z4e21538935
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=536uyn
	w1y6RQbWWyCSj3jN4Z0zAcqDLBbAzsRxGPFVk=; b=EVJpjn1loP2a7b22X5NKQm
	oiFFYnJZRZYio15l/VEqqzGAt1U8lcdhg543x/xQ8M0yxw3xpg9slQCqMiWXbcze
	LlSmeKtXe7s/Nlzg8UaJlwzo5od4I2BagnNUq1qjbTMMDjwTKtzWcfcJq0Qw4q1w
	n0WW1YagLIm6tLOztB/ubXcQtvfnbX4EgAlTUvnS2WAeApBh+Amf9tRbzXUUQl7b
	oGE4tadAgOhIHjwTunoLVh3eQI4hJP/wnPYCOKlddz3ptA5j8SN6yXjWrSeZALAq
	tokG8bnKeko2kazC4zbycpU49boB0NMt5MLpim9ErPeuCy9v4hbSz2zbJk2lzssA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7nchfhrb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:11 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9YR9A2857296
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:10 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8bggcqut-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:10 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AUCp9kD16056918
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:10 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D39D458054
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:09 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9A13A5803F
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:09 +0000 (GMT)
Received: from [9.61.151.116] (unknown [9.61.151.116])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTPS
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 12:51:09 +0000 (GMT)
Message-ID: <5d925678-bd93-47e7-b743-3203ca8464ee@linux.ibm.com>
Date: Mon, 30 Nov 2026 07:51:08 -0500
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
Subject: Re: [RFC linux v2 1/3] iommu/virtio: Fix out-of-order teardown in
 viommu_remove()
To: virtualization@lists.linux.dev
References: <20261129164704.279261-1-cam@linux.ibm.com>
 <20261129164704.279261-2-cam@linux.ibm.com>
Content-Language: en-US
From: Cam Miller <cam@linux.ibm.com>
In-Reply-To: <20261129164704.279261-2-cam@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfXwJsG6Pwi5lVk
 wr/oGTF5x60ftgivgOeg7Q6akCnMx/FnlUTq1nxD9tap2esoGsDEeMlHBkafWXgTYhX92uqNk0O
 8hqWyqJoN2ZIhbonkH/5BZXErkrD38z2QuijpMj0PqWbVhlX2QVRZFtbHmbALwD6yNJODeqbNZe
 GmvKG3GAFcWJp1J37WPCeHy/W9lxkddD3otXLThm8a6UQHgdSu+ecOiHYF1nTJrJcSMjVLMrSOP
 D/vgAp2oX/ClB9iJbOZLmaxsLavHQIshjK3dXo8a8WY8ziSfZlreDa0VlHPe9+cy9R/BOuJJsto
 1zFAoNn/KWkf7Q/Oy0BxsPX32G0KTdDUU2VeN3LzFGI2alLT5UG96Tg7mN5HSXh2P0KLBpDwZJp
 L2mCEBsmjW/sUHG0KRBwVHWbOLCqZX3G6TGjs6lkih81OZhE4pRRGGW9CV46ewjAmab+wkGi3ij
 gwArhyTHCQ05zWHQlNg==
X-Authority-Analysis: v=2.4 cv=Tt5zFzXh c=1 sm=1 tr=0 ts=6b0d713f cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=SepUdcZm2rsj3DbZAuYA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1SBeDZ9HIwhurjXo3RbHbODV4Np3m0Ak
X-Proofpoint-GUID: 1SBeDZ9HIwhurjXo3RbHbODV4Np3m0Ak
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX3k48/cGfdHi/
 vc3ENleZ5xNkxJHlxmDUQ5Ba2XilvFBUwog1h3zZ3WMWTy4HQdGH8Hu4TEWW+ad0SdzxxJQ0MVc
 4fKTTjGtk9jHzt6X7vV3MaHfGzw1URA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0 clxscore=1015
 adultscore=0 malwarescore=0 impostorscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300050



On 11/29/26 11:47, Cam Miller wrote:
> Fix bug in viommu_remove() by swapping out-of-order IOMMU unregistration and
> sysfs removal steps.

The line wrap above should be corrrected to the following. I must have forgotten to run checkpatch
on this patch before sending.

"
Fix bug in viommu_remove() by swapping out-of-order IOMMU unregistration
and sysfs removal steps.
"
