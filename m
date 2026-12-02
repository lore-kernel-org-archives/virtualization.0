Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182193;
	b=PUnMSf6/HiddhZOB3B6c4oov+xLWhhtWpKdn7Kf1FmrNFARPKGxmsO0Cx1sfp8yfdwO3
	 +hccMdjoCmXJP3aKTPJKGXNVPIVDm2g5+ayFK+mr1wg0HaVwJZikJPykG60LxU+qI6mt8
	 360KeHbY6o6padTXFCj+yTAt3mC4k7g3NEnW7U2Fcda/ZfVP9e0ad6ZIYngk+89e9EO0c
	 z7RzUbImIxuGr4RzdqRBLvh9viaEfmFa8IgFLjuks5rBt7c0xbVYFCG66JXJEvV7/oCPn
	 QOwfmv3jMwIKi+feoUjnjxKoPuEejh8f6m1aZgiOiClOUsvYUokxfeHhrAvApN9+Rtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182193;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=6d/TlpTjcpr8ORCGwCfm+/hrzXnarwbZu6XTGTjLQwk=;
	b=IZNz0yk9rhnZHCeoSJlhfsx6GuzGs5Vwk9EOptOVSq+ToFoh8vVBcw55rzf/UE4RIbDY
	 LBG1faiLtmP2WEri3+Y+SHHIWyhxQfXmY7M1qevNrWtA6ITzXQD3Xa5ZLkdNV0Jxtf0NN
	 RsvLXLXfZkba+35lduXFohED+2gXf3rwzTFRdpbuBlgL21mMbYR2RitcOBGUDUgQcoMKD
	 ZU+kW8esFt24SLMCAu0xqMBriGi2YVjoraaltn1J1rYTZrJna9Bjl9ruHAnTYfjh7Dj13
	 STQCZEo431DGBOMWiHDLfuRlYe9vFB4LBALL/FVt3k90yLo/vpwrdeqw+fU2bxaJapw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D171606A322
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 03:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D171606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz11t1796182157tf9620b85
X-QQ-Originating-IP: 6XQEoMsLZ7TLnt8noSWFPIVb+8j1htz76RIdeJArcjo=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:29:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1290360252100381665
EX-QQ-RecipientCnt: 15
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Stefano Garzarella <sgarzare@redhat.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: Re: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race with peer close
Date: Wed, 02 Dec 2026 12:29:14 +0900
Message-ID: <4F56BD84AD04C29B+1796182154.53519-reply-vsock-huxinyao@kylinsec.com.cn>
In-Reply-To: <aw7-Nh5fEE51GYNy@sgarzare-redhat>
References: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn> <aw7-Nh5fEE51GYNy@sgarzare-redhat>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: M5aznPMtO1XHEFL8mbobPCyrf4215Ezz+S1tWktAdK6f7cmWTkE4ORZQ
	KAuxiYzYr1JQdkazX1hFbO4GDSHLqIRdjzy8lzMLcEY/0BST9p7mxG2uTg/NmyMFqxe3yCF
	FzRTZmVJX/8+V5OYv52+iXq6pj+5wqIoMMwB983tDRylOCRkx5wrrHvKzV6ewELT6nnhTDT
	j1WX81RuTWodmFnKyJeQFlQ2RyobLDZOfe6rgQCk8zNw7R/cuPILE1ghHs9Rrk0//AckKbl
	txShrnhyebh4etRRwZ28OZX5IA7VxAuPKLVcPmr4zRIn6Tfaa4s4CPGN1Nts7Rv8fKxUIpD
	JgRhwG8OULd2LUuvyV7tDS9PBNuPWjYmIwPRdNXS1hXyox4/FrAA2uLVKU4peGWFI6u+iza
	QD3oN7VSac2jSDzNdboZLM9q1JHV6IynUsPbc3eCQXjx2ul22M9fw2DjJjRQz7ksGA0SM6j
	STf5lTtjuQoGTYFaEdcCK9HAGnMgm5e1C+u2WNaIVfT59P7EngxIx3DFr5CFZLEYvvV8T4x
	cCS9GIIMPw5FAX2MqtV/cD4ESjln0TmTwYjUbsq5auZRrON568uALdaYxN7fTeI8VmTzzZ7
	M+q037nZTPB+tGSsgxg9bne63aBi92Td8Cmtp3/M2bzTZ0AUZEX8KgSAEPJGr1Bb1KARqg2
	B9OJOHQSTRf/a5i9ADb4w+pjhp1TdUbQuKINe0v6Q2fZbxc18YFb+8b1T+n9Or2ONhgORz2
	0FhYsIZIs6ha4vulEKYpdubK1m//WkQlfZQA2ZPYlCaimkxfy/wEBmDb+M8M1jUxkis6d1y
	dJXyAtYXF5ZY8bHZA4HItc427xbNWWIVY0zKQ4m9sGZeh+nfZPT5wH2HDj8ipMePs/N1f4l
	ukHevst2GseMXR/Qj+OCpxY+BJJhY4L5Ic6/PBNyf2OsIXBd7IjQJDaqwynZRapARMb+iq/
	dvc/y9cdmvM3A6NQbtko3mzbK4WVNEiqV0xYQOOD7GgaSz7EQT8zNyqUdMsekBvseM98v8M
	LE5XoK9hGysksAn7vW
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

On Tue, Dec 01, 2026 at 06:05:30PM +0100, Stefano Garzarella wrote:
> >diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> >index 1e762a4..9dade6e 100644
> >--- a/net/vmw_vsock/virtio_transport_common.c
> >+++ b/net/vmw_vsock/virtio_transport_common.c
> >@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
> > 		(void)virtio_transport_reset(vsk, NULL);
> >
> > 		virtio_transport_do_close(vsk, false);
> >+	} else {
> >+		virtio_transport_cancel_close_work(vsk, false);
> > 	}
> >
> >-	vsk->close_work_scheduled = false;
>
> Why we are removing this?

Hi Stefano,

With the else branch added, both branches now call
virtio_transport_cancel_close_work(vsk, false) (the !SOCK_DONE branch
via virtio_transport_do_close(vsk, false), and the SOCK_DONE branch
directly).

In virtio_transport_cancel_close_work(vsk, false), !cancel_timeout is
unconditionally true, so whenever vsk->close_work_scheduled is set it
already clears vsk->close_work_scheduled = false (along with calling
virtio_transport_remove_sock(vsk) and sock_put(sk)), and if it was
already false it remains false. Previously, the trailing assignment only
had an effect when SOCK_DONE was already set and do_close() was skipped,
clearing the flag without releasing the socket reference or removing the
socket.

Sorry for not spelling that out in the commit message (since
virtio_transport_cancel_close_work() is outside the diff context).
Alternatively, we could avoid the else branch and just replace
"vsk->close_work_scheduled = false;" with an unconditional
"virtio_transport_cancel_close_work(vsk, false);" after the if
(!sock_flag(sk, SOCK_DONE)) block, which is a no-op if do_close()
already ran. Happy to send a v2 whichever way you prefer.

Thanks,
Hu Xinyao
