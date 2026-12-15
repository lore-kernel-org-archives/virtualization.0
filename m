Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376736;
	b=eEXOvEHKpuIrIbv/lRUUJMFJXUMpTb9et8uOIA9OXckO8RDbd16KqisBFj3teF1EuDWx
	 iKUf6lmSxKhCS1Wvj0X5EtBfkUudIL/W+tRW8MYcAVYM8LEFUHqi4OOZZ9XzZEFra7sea
	 EASt8jSyq39Qeu3S7ld03yR1rj8tc1Zh4Zo9hTttX3NWNUfwoQ1rRqpWHs/6QGr6qBtP7
	 VOwU34fq+yfZIdIyIXDfje3tjfWQXKkSsfS7h6rqzZUrMl6U7UfSk7z5MxW7MdzrxhMA1
	 wEtXqzfGIZW/8sa/AMpBgvy5A7t9lrRCyy+lvJPRaY1Qj7XA2tA7rx0M4Zo7c8ilWJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=qc+aCp5MKjGqY+ePumCUu9WE/E7L7E8ZKaChSXlFYms=;
	b=eF/lJcn0bPgCrWXRUU+HgrCmQHcktoS6M+2ZUWHsbndpspSmm3H+RCezHhdPjhRoXQQH
	 QGPnVbBeyzaN02Tf+8C3ZU7ucKQo7xf9QtxiZ5twk68cqpFFsMMk5lqjJaCbbCi2d/hkZ
	 tR3T7qlz0pbCAPrjeDzYrRLsFlr8FyXkSQpWwEppUp6U/J2iaanNjSmj//oWXbNgA/Cpn
	 wIw+xRrMNrFOCIF1VY0U1zq4MOKRa3ioagbqPpBXIa7PREAnSQkayo9HZFVWwltW6oDZS
	 3i2nZXOkoSRHM/uFPYb4jxTitMuCXq+iBUIkuXJzt+Y10aILr6B0J03Z9N8rQ5Mu6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AHDGECgk;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF73606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 23:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AHDGECgk
Received: from pps.filterd (m0109331.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLFops3640205;
	Tue, 15 Dec 2026 15:18:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=qc+aCp5MKjG
	qY+ePumCUu9WE/E7L7E8ZKaChSXlFYms=; b=AHDGECgkFiZEFAIu3DSgRdcpKPF
	PXEkbqUgLNBvzS8fiHhtiukTjr2hush0NZhM5kdkdfQoP4gQV4aFspTMI2JntFxa
	TaCLPcPL8EITgiG3OTnHGn2zxjV43nVZ775Xp4CLwkrkuEb4OEMQhTty2mlkncRC
	ZHr1kItRkzq7QNGhSQrVSES6vi4nOOVkEsAuP3RkakMhUCM6WGfE76cqBFv8MPr3
	wXRHASlqJHvsw06iIBTUD3demtaHfonpwTE238B6csf25dAhb6mkHXIrFmO6qo+7
	6gjrcqz97yFuKe85zZjPc0ZP7s8yXMHwRhZDlcvbD00OM3rOkSsd+l8tLig==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jk5sscrxb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Tue, 15 Dec 2026 15:18:50 -0800 (PST)
Received: from localhost (2620:10d:c0a8:1c::11) by mail.thefacebook.com
 (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.58; Tue, 15 Dec
 2026 23:18:50 +0000
Date: Tue, 15 Dec 2026 15:18:49 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Stefano Garzarella <sgarzare@redhat.com>
CC: Michal Luczaj <mhal@rbox.co>, Stefan Hajnoczi <stefanha@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang <jasowangio@gmail.com>,
        Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
        "David S. Miller"
	<davem@davemloft.net>, <kvm@vger.kernel.org>,
        <virtualization@lists.linux.dev>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Eric Dumazet <edumazet@kernel.org>,
        Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayHK2aWb+13x0b+Y@devvm29614.prn0.facebook.com>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
 <ayFn7OQ7GudPFapx@sgarzare-redhat>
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
In-Reply-To: <ayFn7OQ7GudPFapx@sgarzare-redhat>
X-Proofpoint-GUID: sAnMBxhufvcHRT_7RVNtX2RIUGXBJ4HL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MiBTYWx0ZWRfX0GQ0If3ngn53
 ZB+cnePD8LWVLa51JLuh1rwvr3ZANxKApxJuMmHPy/c9Q3V+lb2KgkAnwz3A0A3cYe4xH6D2TmR
 oHNNAPLnlo7gCMpXzHdnOCsYLythWMMMY6sDDHaIRvb/S2uG/JJJBiQ1+bup0856IaMiIfh+yIS
 jv2mihgjfpF/9ckak3wVsE5rfDGzxk0XAtRYy8FcpfJpZXR4/6qAuqK+g/lY7fqzyL/GyGEsXJm
 P55vBEgyjobC6ND20gHM/QziDKhU2pAjS0s4AGnDSlu79/NjmNLE53tpZBoz3kSBmUWo42PQJCE
 0aV+ZbHjQ67SALzAGuzngUtBzRzfnXLcPcsXE2BihfaRYmC3Rt/dYrqBVrs8j/kuFfuomXK9ZuZ
 ti74H5QDTDYcWUZW7h+4ApuELuTL9iPRBUKstWOFjyA7U/9fpkmF7aPhRgUZD2+FYdnrnDh2+8K
 4GNRvqPaXs+7dBQEAQw==
X-Authority-Analysis: v=2.4 cv=YeIodARf c=1 sm=1 tr=0 ts=6b21cadb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=wpfVPzegXHpEFt3DAXn9:22 a=VwQbUJbxAAAA:8
 a=20KFwNOVAAAA:8 a=XHNQR7lUB3yk4EoXbUwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: sAnMBxhufvcHRT_7RVNtX2RIUGXBJ4HL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MiBTYWx0ZWRfX9UjEU5ia/bUl
 p9pcio8Ls6FgnDieo7pfHhwRv/M/xJa7xOXjo2GJW7ob66YPX3tuQTqevkJ03ZlZxWX4S8BWrlT
 c3b2+4bDS7BzJ6gYrvZiRP+p+6IJf2g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01

On Tue, Dec 15, 2026 at 05:22:54PM +0100, Stefano Garzarella wrote:
> On Tue, Dec 15, 2026 at 04:59:40PM +0100, Michal Luczaj wrote:
> > On 12/15/26 03:47, Bobby Eshleman wrote:
> > > Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
> > > intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
> > > vhost_vsock_reset_orphans(), which still sets sk_state to
> > > SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
> > > 
> > > Set sk_state to TCP_CLOSE. Like other cases of the peer going away
> > > (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
> > 
> > Right :)
> > https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/
> 
> I saw this patch briefly this morning and told myself I'd take a closer look
> at the ML because I thought we'd already fixed it, and in fact...
> Thanks for the link :-)
> 
> Why haven't we merged it? To send it to net-next?
> 
> > 
> > Note Stefano's R-b. I don't know, but maybe you can carry it here.
> 
> Feel free to carry it:
> 
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
> 
> @Michal but since you sent it first, feel free to resend to net-next if
> Bobby agrees. Or at least we should at a
> 
> Co-developed-by: Michal Luczaj <mhal@rbox.co>
> 
> Thanks,
> Stefano

Ah whoops, somehow I missed Michal's original.

Yes, I'm totally okay with Michal resending his.

Best,
Bobby
