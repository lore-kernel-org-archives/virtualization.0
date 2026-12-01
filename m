Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146562;
	b=dyrs0IixQpeKHeI0JObvO+/MWuW2uzRJPHz0PYoPaHaMBFYHtq80kPKzFCmG4wLjnKgv
	 Jzxgy3kMEkqBE981libD3lEukmLU4F/91oN0QKMZY41ZROHb/GcBiddev55G30lIuUMqR
	 rYO34r2VDT2Y7BMo0sTzossID1JZPXLFloIuZ3XOW3Qk8shMIX+15c0XTQowp9hP90IH3
	 q+dP0aJhW+otO/fYnZCa3q0iQuyZsbchBt9Fk3CGxG3th8YT7bcsaaxQX1t+zAGNRQr1x
	 O+zIt0qcBxdHbqmEISVHmuLzF/ElSK9trTLT8llNLpwh4fqQEPdwYbycSYyHCg6lQPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
	b=HlLRbBc9BbOeklPl4/J1bVeenTLwLGVYTUYa6KK0MxibLoiu3LlgUDKPWi11a+YRzuxC
	 bBhxNlMfJHF4EbjKMrK1tdilg/jvT/vnR1Fmc+ov1MdZFHsCpn9aWsqoqal8t2uyPklkP
	 CAmip3cKGKJX9mnhDp0y2PZMfwA+2zLCz3bGYWksDzyQ4h1B68fbrA4JJlAoedV1uN+zX
	 e7g9fZ6o7O5MT7WcugxFp8QImRpgfFYb6RQPhxH4D8NLzMFHrY7lxs2PWS2odGkFalR8N
	 cAH4PyUaujp+eve7668dB1pFeSutTeMUdmOeek8hYWbTDaE7ulPCxFmnqcBZRCEIXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HVKu/yMA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTMlrGcN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75A9606A322
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 17:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D75A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVKu/yMA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTMlrGcN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oUG085579
	for <virtualization@lists.linux.dev>; Tue, 1 Dec 2026 17:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HBV2qIIvNDm
	pDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=; b=HVKu/yMA2pGPuNJQjuRYPcTJ1o0
	hvKiHLAU8IJwc/+xzAR9okGEZWeeTzcaBy4IrnK4XmxZFLCXm4MuOdPMivMJr2NL
	EpWCfC1+vaHo58EAXv6zaxs8fTNXaqY9EKVi7FFYiBonmpwHEO5l51oi6x2t206V
	wrwAFO2LMZ12HfPjUu6MVnUcqQHSobf5p4kjKkABA456QG+WqllrPhGnv/kIvRmC
	BLg02oWJ5Bijy7xU9h5s8+Hzjd8zKyfq5v8W1+Klx0E8VKEX6lL6mBGgmzNgVRvs
	OanEJKEkkxm81sPfRd4UHC2ofg0rpqvSDD9++albI0x9xkI564teXLKG/eA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79qjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 17:36:00 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so8748521241.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 09:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146560; x=1796751360; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
        b=RTMlrGcNqHGH/w9LaB7rdPYM//mfPQ+ByzM42gjCUmlXx3+QvM7JBBbt5UsLxtLFAr
         zXcHqa+CLeJuaxzgH/6ya6x9lXBkxbGv5EyFhxd3VdaGXrywm2ZViVMsb10wAkelBn5n
         cUiYQybaBuZtznyp30J3kPWma3HN+ZDkyyiflLgf5weSwnOAvCtgKCazjszSvd90bQ+1
         59cPLe6sql+ly08+/EvnEfMg6UygJj/sydq8cwYPVHvZS+UT5fF5k5LTKbMj1Pl/H2+M
         wqNLFcXAWeiHcwqP1AZxlzZO0xsli0FQJ+6uVwjAb00FFmFWrskOAY26Qr5ZhFyb0L1r
         7kiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146560; x=1796751360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBV2qIIvNDmpDbaE5rFwWgcFQc4XBCXsAwgM3VuLIRs=;
        b=jLkQBjI2G3GXNRjFCf4Tgw/oVGyf4K7Xv/WMRr9yIicQbuiSKjY78h+tY6QhdOSIH0
         KPf5RsWV1Yls4mpFqzqXiW45fnO9DR2AtabJrlY1jPBi5cAq3OgYKpHbH1rpFP4uGV8b
         o6hdmDgcfQvjQgZmf5YPmD6J8zhLIUrOU4OfdEtRhRkYRSI1nr164h1AS2Npfx8hJQ95
         aIjNRCXAKi+XlboFErJunvD9mRUmtmIJjHKdsnHE4F8wNwIFjT+r8K5g5ZpaiNaXCS7r
         QiyOjlqbTNL2uD0GvwLnxSkdKHfSJXQTonjE9DM1APMeDLX9QInE6O33nw76NQEJEvwD
         xCiw==
X-Gm-Message-State: APuU4Z8vS/gMFvTlAUdcKmqr40BPMxSAYTmmd6KgpWK5NW+3P4m8bgc3
	3MA6BHKijYsxzVeZUqwVqhuTyuo9WyD1Ol5H5unM+yFNDHYhkX4NyY45rAbaTlN+A3ySqt2KAtq
	riJgTKKt3mkqLc7QOOOQGy1/TlSAabS347iwARhJXlNVyuXpGBHe1hAkQfUJbdQR9bMIxnQ==
X-Gm-Gg: AZFdTZdrNnQyak+2xJVO7dUwTOJ7jISn2HxsVRzYip/a+pBv6TYmeUeGxnJLRDy2OYi
	S9HY2nE2CY9MlpashvOnIMJ5qATy0Qzzl5obQIaNSFnhcHVjjhPks43QOADUB9CjM8+h4NXyCzp
	DmPRUNYclClwDjioyQIuNjkj0345+XlR54eAkOt9CyWM390BcpEjzxC/j2CpiAjmswIWLul6y+Z
	Jlvi/YDBZZ3DQu02JOWluy9jgBkEXcQtaNbbMO5pK10ktl2yswdjMXwt83aT6BvtNhIBhwOwCV7
	vnq3E4J07mXzd5reFPr0Y/4Z+k7mCxQLDtm4lM3wqJDRF/3x2zJBqB6Wne+1l0UxUwZgVxmMb0v
	kEOTKBttUtjfLOOnpMgJtkAe3qddG/WG6HZQA1mjhwRByK5zceC9wGsqHfs84DacEP0lpQmZLtg
	nuMWeB
X-Received: by 2002:a05:6102:4189:b0:7c3:ac79:9b09 with SMTP id ada2fe7eead31-7d7395b0aeamr24256670137.30.1796146560209;
        Tue, 01 Dec 2026 09:36:00 -0800 (PST)
X-Received: by 2002:a05:6102:4189:b0:7c3:ac79:9b09 with SMTP id ada2fe7eead31-7d7395b0aeamr24256640137.30.1796146559771;
        Tue, 01 Dec 2026 09:35:59 -0800 (PST)
Received: from QCOM-WFsSr66Fqw.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm339386455e9.0.2026.12.01.09.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:35:59 -0800 (PST)
From: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
        Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
        Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
        Trilok Soni <trilok.soni@oss.qualcomm.com>,
        Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
        Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Subject: [RFC PATCH v2 1/7] uapi: virtio_ids: reserve ID for virtio USB device
Date: Tue,  1 Dec 2026 18:35:30 +0100
Message-ID: <2f8bbf4790fbcbcafb646362290365c87f77b28e.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com> <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX3yqR1JUAZIHN
 B0kFfPYQMxJ3Rzc3paaIq4Gu/U1EFRU1Fkvp5DrPir8Z7J5MyiLqdg8mkWx51qad002yc+fxzb1
 a6w+8vRKXKKuRpeMoamdG9vG76w19NyjLkGQEBeXHRjA/ZSK0jvh97+++kWiEps7Vnxq1y3FIlA
 qJMjsI7MQVPD36Dllr/HQu9s5q6wBCmU9MpfjAtk3TCcw6k9VenEzjeiS4Ysv8QohktkBThn1Vs
 ZJH8goVZCFCkdYRzE87k8yYU3G0dSPw/Ed2wSubOOD893LQIr/NRJuZQ6PVI1oQ/v/lfAOP4xyq
 5ml0x3myEOdX7s1H/qKoxPKy4cp51SVpfMaZK+3XqHYzDkn1S9J4j0ByjukBKCRPfstSydSqHo3
 seekR8P6UTxeIZR5xhoz1ndwA8eg2kdluK9Mr4DCizDFuZoLsSFon2HDcUswuGvFRFfVcRsCbYW
 h+/0fhi41uvQZd/thlA==
X-Proofpoint-ORIG-GUID: kLfJN4m20EyNDmyGWNjg42j2WBAz89sh
X-Proofpoint-GUID: kLfJN4m20EyNDmyGWNjg42j2WBAz89sh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MCBTYWx0ZWRfX29sJw/sz/1et
 xGQ8o+Dj5YzikB1Qug79+FLU5U91QkfT7AwocKnnCAjurqwPx8wEeZArl8a6IKsRhVvRo4eNcf4
 jZpvatoRsnWW49PD+dckJx0OCAwfvMc=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f0580 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Pl0MSoM7mtt0T987DMgA:9
 a=o1xkdb1NAhiiM49bd1HK:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010070

Device ID 49 was reserved for the virtio USB controller device in
the virtio specification [1][2].

Sync this one addition into Linux, matching prior precedent
(commit d5a8680dfab0 ("uapi: virtio_ids: Sync ids with
specification")).

[1] https://github.com/oasis-tcs/virtio-spec/issues/211
[2] https://lore.kernel.org/r/20241129111325.952-1-quic_acyriac@quicinc.com

Signed-off-by: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
---
 include/uapi/linux/virtio_ids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..a3bc54602679 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -70,6 +70,7 @@
 #define VIRTIO_ID_GPIO			41 /* virtio gpio */
 #define VIRTIO_ID_SPI			45 /* virtio spi */
 #define VIRTIO_ID_MEDIA			48 /* virtio media */
+#define VIRTIO_ID_USB			49 /* virtio USB controller */
 
 /*
  * Virtio Transitional IDs
-- 
2.49.0

