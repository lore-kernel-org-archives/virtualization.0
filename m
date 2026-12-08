Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697828;
	b=g4DocXGO81vGGUcm83kvc2d3VPgMV1CbWu7svrIuccUUO7NyBHYFFbZ2kw6+VqcRXgei
	 Xbqq4Tmu17HzO4zAehqUSqhuct7ravft0lEELuSPHaCOW/uSr1DD9htMBQan6BGy/dDMD
	 LvpzwfTq1yd6VP1w8gHf6HHhz+idF2qzWW6BRgy6682lqYRNO0PzN8meHxidfbnHF0uNG
	 Nbf1iHq/D2ldXv9G6kza3jNEILvDebM67792BCFF7DCpFVNoXgOzuPjqm7IYmCi5fVaRh
	 deFEBCm1GcOX2YxsucKg+M3y1vr/WDKrUJeKU6uufofZ1+mIZb7eVmUAZwC5aT/GU2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697828;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nAExnb7HncHfHhf57oaxmOGU2lu5rB19ESmeoM/FUwM=;
	b=Er6didbsI4qrBziZIK/QydRgw9g5101ampLtDjMV/O8ridD2HXGPAn1YN5XroztgdZxx
	 8JkJC6Aigul+QJ/0IzuyOGQjV+t7IhkY1VTNWcoDk8DQwdoE6Z6wjVcu/q4U9MeGu8/ea
	 JeK036rvBWrj7Upw4VwcEtlSNGaDzFKdDEwr1RKhiJXRAEl0MOpgFk+0Iia1YMBRPnQ1b
	 Eld17Cmx8lSot24oKcYCNOHxgJRcNymLWKK03WdtQ5uUivRjURKwjQNjDOus7FcYRCS3w
	 rWUTTmZCQBqX6npH9nqoAzzoS5/8EGE57A96KF/z7hmpRApc1RtcvK4fXh1t5WSbUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fh4t4ifq;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 95A0760A2600
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 02:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A0760A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fh4t4ifq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fh4t4ifq7pZsVbxXtUEMyrUwIgcnXMye1112wwyxrLaT00NakDWoflWF2u0YT1fwN3b3rXPOPTUfM
	 8zAwIUZ/VSG9buEKs+UZoqRqGyTF5DByra1rau8uC8HcEkYg8XQ3XAf+ONaYrGhCQICmRZ4ie8b+W5
	 0Lq4BtfokwIBy53M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b176ee1c4b-c7211;
	Tue, 08 Dec 2026 10:43:46 +0800 (CST)
X-RM-TRANSID:2ee96b176ee1c4b-c7211
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b176edcf77-13ebe;
	Tue, 08 Dec 2026 10:43:45 +0800 (CST)
X-RM-TRANSID:2ee56b176edcf77-13ebe
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [PATCH net 2/2] vhost_net: drop TX packets with a bad header in the XDP batch path
Date: Mon,  7 Dec 2026 18:43:37 -0800
Message-ID: <20261208024339.10809-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <OS3PR01MB10251EA8AFAE703FF475BD621E7572@OS3PR01MB10251.jpnprd01.prod.outlook.com>
References: <OS3PR01MB10251EA8AFAE703FF475BD621E7572@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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

[Resending with the lists on Cc, the first copy reached Jiaming only.]

On Mon, Dec 07, 2026, Jiaming Fan wrote:
> > +				pr_debug("Fail to build XDP buff: err %d", err);
>
> Missing \n?

Yes, I copied it from the "Fail to send packet" message below, which
has the same problem. I will add it.

Sashiko also pointed out that the vhost_tx_batch() call before the drop
is no longer needed: the dropped packet is not sent, so there is no
ordering to keep with the batched XDP frames, and the flush only adds a
used ring update and notification per bad packet. I will drop it too.

Both will be in v2, which will be this patch alone (see my reply to
Michael on the cover letter).

> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

Thanks for the review.

--
Haishuang


