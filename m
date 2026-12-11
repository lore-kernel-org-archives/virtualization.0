Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987034;
	b=bW/wbsPws8sqYdF0P2CSlYa0qlcv3G4PdUO1g8Uc4SlbzbBW7dtCVdzm1LrZr/Wr5PmH
	 Zd1HmHlCXki6+F26hcIxexy1rPLh9Uc3SwFvDDW7cQEfn0v51DMTCbbgE38lvicJmAVU/
	 ugi8HP5Q1KvPc2UYat3QTa65wUi+Cm/R93NwFcx3c2x8VljlHwA6ZXbIM3Y1qUhDXZmJd
	 Uzkxmckocu+nhvskJou/egA01I00cgnPzFMJRXV36ENfkTsUvKLwlMHYNjw/2Symlny7Y
	 K2UWSCRUrDclS7fuymk3z5GxdR4DAGKcqG6Ad8OD6pw7of9p3/1q2ZAuxnqScuWFtVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987034;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OtHY6VLvBidh7WCiDjBQ6ki+h3fj+R7AmS+LWpVQhv8=;
	b=KkRLlbNE5zOkDOzsPYQm0B+kNC9gUgbn7gPtCOiuXSNRo3FxJKrxfY3OcrLoxmt+WChs
	 /iqyvCE/igAQ+3rW6d1dn95rjBrNC2hKMXOKyEBIhOev51kcwJe3rHGgYRK6k/T2PHP6Q
	 JZSg4NkdVF8fitBoVnyNPCgh0MMEsHf/8E5vzKBNIQ1iRzk7XaKWy7yyls5nwfpF39cBQ
	 U2Wrggz5XWoJgwyFv5rskiARiSOOr/JopGOOoeLt+RHdYueCE93bZ0WqmjCHwpZxuPcQP
	 fSDdaY6i/RrCQBCBofTD1UdYcOO3xjDVyiOX58kHOdvLJ6bFkVRo6kd/Rma3941f7uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=VcCk0WF6;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74646606A327
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 11:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74646606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=VcCk0WF6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=VcCk0WF6T/e3OH/S3P84KtSc7a+yGR5Rl/BOCS2SQEtRERcFQTXUj62p77EmAJFcrEaQZDMLgVNuB
	 6lLCyqni18kjnGb4hLRcr+vSa8yfMgqtWpMX88mXeslt6DVfAoQNtG6v8Yve5YWIrq0Ao1sE3ezm/f
	 rJ5hYTSlxUnrj1Ew=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b1bd88c442-e81e8;
	Fri, 11 Dec 2026 19:03:43 +0800 (CST)
X-RM-TRANSID:2ee76b1bd88c442-e81e8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b1bd8844d3-b1f03;
	Fri, 11 Dec 2026 19:03:43 +0800 (CST)
X-RM-TRANSID:2ee16b1bd8844d3-b1f03
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: Eugenio Perez Martin <eperezma@redhat.com>
Cc: netdev@vger.kernel.org,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
Date: Fri, 11 Dec 2026 03:03:28 -0800
Message-ID: <20261211110331.16382-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com> <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 08:57:19AM +0100, Eugenio Perez Martin wrote:
> > +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *arg)
> > +{
> > +       struct virtnet_info *vi = arg;
> > +
> > +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> > +}
> > +
>
> Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?

The driver doesn't keep the VLAN IDs itself, so it has to walk the list
in the 8021q core with vlan_for_each(). The callback has a different
prototype, (dev, vid, arg) instead of (dev, proto, vid), and its dev is
the VLAN device, not the virtio_net one, so it needs the small wrapper.

> The code explains itself, I'd remove this comment.

Will remove the comments in both patches in v2.

> With that,
>
> Acked-by: Eugenio Pérez <eperezma@redhat.com>

Thanks for the review!


