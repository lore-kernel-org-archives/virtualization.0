Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723434;
	b=pVrNqbK2YLsFTLzwVtv4pFrtl9giZBK9K40a/FvfDg8LR4PxU/czTYIdDVwVNWVy6VL0
	 pQOzxk+wHADwZkUJNfX4cDQ5oN5tKO2XtDq0QlC6VtHAjjO8TNvhYMGdHnkpLFn9NkJrv
	 HxMWloj2IUg0HbhH6YwQDLADQ9puLIw0cldNmcyKIHXP8QD/EuaUJYVH/0fd0k9JYeiA4
	 +7irHw0MrBMf1OPPZi112v9eJkJ8EAuCdU5qcB225BIFUMvF19CjVKzUiwFsNNvQbZG+D
	 WXChQw4MrkTFj1qdAWJAUYywk9N0iS0aqveLIE67+6lnLc0jPSwBZk6bufd7vmE60ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723434;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
	b=ivF6U6w+GM+O5xmFcBbU5V897wt8fhhUmQhsgDVqk0eGrmTMqDcquYOASXmS7BsipY9D
	 8jAcXodH1kjig6QgyoS76JqVs3T9Rz8mEKxAuVMZg2loy5WlvDsOlTTduTShCwgQ3rK39
	 gCTTacAiT0rRpczcAWY3/bVATxN7SSoIeFbrqmxpN42aa9Cfzod00tVz3DUcNbFzEQtoc
	 Bq+m5ZZZ6IQLH2Ls2ESY8VXpXbdJRYwEvIALnzeWxQ2NzP8ZnWI0OcrCk6WiOu5V2fbuA
	 T//KOLqJgDLEqfGJQCyW/39VWr/2msfpVCZcNlfvndAX/O21skKOzqGmVizibX255SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L2jTCu4x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F09606A31D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 09:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4F09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L2jTCu4x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796723432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
	b=L2jTCu4xmDe7vvkUIXnIEbv9xHve6o+Z/nHR2gb37sF6Vi2PULMOsVPNsjToVRIRhg1uY1
	hSZ109rMFdVuPS2J+04o4kYAsHY8yZWpTzxVAFFqLSiR+it3nMzgE7MxN3iH87TKqK9uwt
	MVacQq4gdcsmwMkzF55JIPVvXlCnSQg=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-549-v7Wx7GtCOLOPxjwEkzbgxQ-1; Tue, 8 Dec 2026 09:50:31 +0000
X-MC-Unique: v7Wx7GtCOLOPxjwEkzbgxQ-1
X-Mimecast-MFC-AGG-ID: v7Wx7GtCOLOPxjwEkzbgxQ_1796723430
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49337a224a8so2797140f8f.3
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 01:50:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723430; x=1797328230;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TvVp/k42Z4hAwYLSA12B25oSj2kBVF7nF6Bw8LAOLg=;
        b=Taf8nOdlP/J8Kicds02O13L8dQ0JWcDx01uPNjoMFOk6wSSZX6szMoeFXjOPzVTARb
         cfvKcAIqoi9b0lEUZxjiwh9k8yCtyXajDe9ux3QX3/gOgOeB+d8arwC3aY/SDNTY+hDT
         JCTv/bpUdPYLJizxEAtRjdm2OKFEIsUpKlaSMamzj11Y/5i0u8azfT/sgwmZ+jIKoXZt
         J8Zfy5miMXRCEGVU0El/ir8Rdy/mfz1VxqJV1dCvI9kgEq1CZK50saeG4rAKkn2uSUAr
         6GMYszTbs2Nxb0gPM7BcoxFHD9WRXGQZi30wvUpVCsBPVymJRbQo3PtsQzLDSRzHfhfi
         e76g==
X-Forwarded-Encrypted: i=1; AL+hErHLz773YK36+iczw/PeZUY3LsG+kRk+qCkGcxBwUdpbcqyT4ATdYvPHts+oni3cB1vdO7wX/M862lAyVC8tig==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGlPDDN9grBMdI9uvCx1dmOr+C8qzW0N14SfkcF1BhLFqHDY29
	QJrmykNSbsY0Otxb8cpIJgeeTYWq+mvdb0aMAkiihDUh3nDJWRo2qMgvQ6/XDdqTbj/q/VXEDke
	kOdbfkcORYADR3lsXblnmW4mfF95P3BcyhwOa7w9VEUSNR1gQik/HZfrUwiamyRKZcucFv5STKf
	cLQaY=
X-Gm-Gg: AZFdTZetcmus+mnJc24RiH8W2RhKyugS9oNV8MjahSMiPABwl0pkMSkV0gqBC0V4NU3
	DS2JU9Row+jhBS0Z0jST098tBcOr4D3ewKggNgeUiR4TxpDeBHSVmOyety1YdbRL5Bp6nrax3C+
	X2N9kaZoTStdwI2pxNTP0VhzivySkGf9GJCPpiCrp2N97hMhVaqxs9LRGlVffi2m6ca221GPIkt
	pQTUXDtTHiSbJYrom0/J6rKySsIS3H/DiaTQ1zNjdNQoCCZuan93CWAWbTazsNF2L0F6/sexBxf
	pIgdT+6zVKGLtPdoADIF3KBSKjiJFHZqknM31CaoXFNYyeg7cd1EDUjCoMHigmVtGwtyKjrTG9E
	3J/MpoCR4gzjhb4WQsf+8Ftrn0VO3CE9wdHYsvaEt
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr18008096f8f.33.1796723429781;
        Tue, 08 Dec 2026 01:50:29 -0800 (PST)
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr18008035f8f.33.1796723429072;
        Tue, 08 Dec 2026 01:50:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm28752374f8f.28.2026.12.08.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:50:28 -0800 (PST)
Date: Tue, 8 Dec 2026 04:50:26 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	netdev@vger.kernel.org, virtualization@lists.linux.dev
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261208044922-mutt-send-email-mst@kernel.org>
References: <20261208033649-mutt-send-email-mst@kernel.org>
 <OS3PR01MB10251077C22F2287F08708116E7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <OS3PR01MB10251077C22F2287F08708116E7562@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Qg-eRU-7fAq8Ttj9uzVQfwbc72kM02vEJ3_z60E4G54_1796723430
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 08, 2026 at 09:29:54AM +0000, Jiaming Fan wrote:
> On Tue, Dec 08, 2026 at 03:37:38AM -0500, Michael S. Tsirkin wrote:
> > > ... but the batching mode
> > > should not turn a dropped packet into a dead queue.
> >
> > Why not? It might make debugging easier.
> 
> Sure, but isn't XDP batching just an optimization?
> 
>  - non-batched path: drop the packet
>  - XDP batched path: retry indefinitely
> 
> Why should the error handling semantics depend on whether sndbuf is
> unlimited?
> 

Maybe it shouldn't. If the change is rephrased as "make batch and non
batch consistent" then i guess it sounds ok.
Pls post, I'll review.

-- 
MST
