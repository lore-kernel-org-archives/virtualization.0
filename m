Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064609;
	b=cOMkOQY6ewpvDngqA8+Zukdj4dD+vHYYtp9d4/USRFFBxcGYOMFyuLwW2vMqv1iEqGO8
	 pjmiQHCtjKCC9OMwQqPx7A5Vh8M8e/otGX0nsRiRH2WiztL+QUwYeTbFcVstbDRy8X082
	 7Cc7kKabupdVG1OoVIP+6LfT1gFbRMGXGK0RGyXB59q7VJws0hn4MGOjOKb0FzoILGKt0
	 t69pSqJYXjSCeTtrlAXta0fWva58ZfUekyOUeytXN2ZR6dmfFmkJSOgXEi54BX/YbrpoX
	 XkWwJN9tuaXLYmxJlk+F2Dk9nWnH/6Y64CMsIRRfR42dXqJyMuXZhijbf0bleg4CIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=cMGEhnCE3F4G1UoIGkzdNyuQIONmtpqDe602ZKwKYx4=;
	b=YVx9FgMBfzwCFFL8z/FTt9G7yttC4ehhCazmBmyJjoxQZGX/E6rVICqef9IBssIahpRp
	 wpNXo6Ls1Fhaqf1sSNY6Cn7BpNdTVtkQzzEc1M0xWQoIz1C0BSNv4X/aadOswc3DRV75Z
	 KQt+aG72Zs+oSW9mb5tAXmreyNkC2K1ZdK0RqfPA3N2DlVOoJ57oCnvUvvaruM589uNC6
	 TLc8pyMVwQB5ezsgUpCHXWy3OOyjt6IoCJg+nHl6MrJ9g5D+dmYqm4zVx96+MVx3AOvD2
	 cDCfuHoBtYRyrXmFBJpjuDixUfHlEuUxpIv/mzTtwVHH6WCJ8Or3iRpBIGYGRwWUeFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ob8EDn2y;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0F7606A31A
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 22:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=Ob8EDn2y
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNJNLIu1704159;
	Wed, 23 Dec 2026 14:22:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=cMGEhnCE3F4
	G1UoIGkzdNyuQIONmtpqDe602ZKwKYx4=; b=Ob8EDn2ydqOJkroZ/TXVRyD/aWH
	GohNHix+aNzJiJLcinicQ8MJw/TVfp6z0dQ6nYCFGKP+HFaCn2g4YJjwMqnToq3p
	RLroRqp3hBA7iwIoaNfkcduLBjdvxEhhuuwrLYm+m0IHmhyDiFFC7sx5AI7m3KXP
	7438TMV9UhBEVbOSQy7YMdUTqlACUslBePjQxLbeHlrZUQGGZ6cCqlCc/pk+ZM3I
	PgBXOKojwpuYL3Lyx14BOgOEd01cQ4jbWWlhyr6N+8vuB+rVyCa7nfaDarX2jhkC
	cTB/JuKfn456KYps9Bz+9eVxLXUJlsVVsIWrNAjEMwyZErkdAikaI6qKBSA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jqxchyfq9-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Wed, 23 Dec 2026 14:22:55 -0800 (PST)
Received: from localhost (2620:10d:c08b:7f::2ddd) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Wed, 23 Dec
 2026 22:22:55 +0000
Date: Wed, 23 Dec 2026 14:22:54 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
CC: Stefano Garzarella <sgarzare@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet
	<corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Stefan Hajnoczi
	<stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Eugenio
 =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
        Shuah Khan
	<shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
        Donald Hunter
	<donald.hunter@gmail.com>,
        Eric Dumazet <edumazet@kernel.org>,
        George Zhang
	<georgezhang@vmware.com>, Andy King <acking@vmware.com>,
        Dmitry Torokhov
	<dtor@vmware.com>,
        Willem de Bruijn <willemb@google.com>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
        <sargun@sargun.me>, <jlinbox@meta.com>, <sgarzare@osdev.it>
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayxJvjf+rZASs7yG@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
 <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
 <4f00e533-1cb4-4197-905b-f4a6c486ccb0@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <4f00e533-1cb4-4197-905b-f4a6c486ccb0@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfX/sZaCoIwKG2J
 yjzUtHxBwjKYXi44WECRPki/L2u6fO3UTuY5IjZRWe0nGYwUaBsIcEZ4WwZbSl+HKNehlUqu7s/
 2EEwXyAYwPj1auYHcBsVJDXUDmxtz9U=
X-Proofpoint-ORIG-GUID: uMmYZKiMBWdxoajQpDkS_4ggnOpGqhFP
X-Authority-Analysis: v=2.4 cv=IOOXmQvG c=1 sm=1 tr=0 ts=6b2c49bf cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22 a=VwQbUJbxAAAA:8
 a=VabnemYjAAAA:8 a=CRcUp9I-XJ7Idn2XxGYA:9 a=CjuIK1q_8ugA:10
 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-GUID: uMmYZKiMBWdxoajQpDkS_4ggnOpGqhFP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA4NiBTYWx0ZWRfX//GLcg3FMuAg
 U+dN+JVvrPC1yVE5WUQCaRCEKr6MPIXuZ6PB3WfpyMMIEXmr/difCrbfmGzTo4lLPNu13tAgVmD
 6q+Ncf5CQ6wxwfZIs0TwKNfK+N2tBJwV+hQ3ZGhF/EM+h0lNrGxtJY2wa3asl2ymAI949v/vrVu
 W/HWNRzLCnNrSLJJokj1uYFG3qosTIEzWfTEdQZNnOaFiVw6MF4Xn3ZMdBYLm6Hvj+/NvIeEqKy
 mTy3pz33Nrtr4z3DY0fn8HO2i6IbqKcFceloLGrfqrK9pVcMz6P0/JyrW+IU3e17TXFKqIzXMO8
 3hYytyXICfmU4D3uLu/Hm61uqijVP76hEOMDxVhMcOydbCpwi8qEqBFz1M1fbtrnVLITLyLTVy+
 VmV/JuyFMuZ5Ep1qyJ1mEUuSrwljcoqgMS4ZJUXSzHCAM0QIjZZEdy1taJpgM9UTiyfVkX+SLjD
 Ky6BI1Gorg/5AXmqL1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_06,2026-12-23_01,2025-10-01_01

On Mon, 21 Dec 2026 01:19:32 +0100, Michal Luczaj wrote:
> On 12/18/26 23:40, Bobby Eshleman wrote:
> > On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
> >>> ...
> >>> Connections that can no longer reach the device after a move are reset,
> >>> so that a namespace which has lost access cannot keep using a socket it
> >>> opened while it still had access. They are reset the same way as when
> >>> the device is removed, so to the old namespace a move looks like an
> >>> unplug. The assignment holds a reference on the namespace, so deleting
> >>> that namespace does not move the device; only another assignment does.
>
> Only another assignment... or unregistering the G2H transport, right? I
> think net.rst says so.

Right, I'll update this in v10.

>
> >> [...]
> >>
> >> @Stefano, @Michal: do you want to give this version a look or do you
> >> want me to send out v10 with the Sashiko changes?
> >> ...
>
> Did my best, but ended up with just some nits in #4 and #5.
>
> So for the series
> Reviewed-by: Michal Luczaj <mhal@rbox.co>

Thanks! Collected for v10, along with the two nits.

>
> I did not run the tests, there's some conflict with
> https://lore.kernel.org/all/20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com/

For sure, I'll respin one or the other depending on which lands first.

Thanks again!

Best,
Bobby
