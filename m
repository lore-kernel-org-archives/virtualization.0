Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147366;
	b=suC/mBuBrqMXDfmoPunOIjakVli0DeIH40ODUxKFyQw5bxcnLCqSWt4igysai4RN1BdZ
	 3RysmU9PoGXxkUSQUyGjzG4xKVjSQ/Ca2WCCv6e1oNLaCA1kyWUwhgmNtZzTBoLnGCYoN
	 DgtZfj7q2jXfVYyFQQmVTq3IHUs64YXtHVj6pGA7AADPWaI4VCMP0sNzgTfxOUe2fmiSq
	 P+kzC6F86Sr5LFbX/4eX4EdPBHVPcy5Wzzx/sVFpZx8RIIl4Z/1LTlDe2l9WmPRUh5QuJ
	 DJn0ueU+74LRiB6xmbj2oC7GOOpe2nPD6FfrQsIjQ5LEV3OiR38vHooYjLJRqCiWeBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147366;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
	b=Vuzbvd0qBG27Ytn3CmymY6nuRl0T3lShs0vUkMW7PQtSL6GkUjHhYaLFs2odYSKnop0u
	 5rIqKT2rXJEPUbySB73eEU132CkyfXmtplazphOCe+1uKwvOqzm2oriAni1kBiSJmCLRE
	 KAWf6LXbdUMfE33vegUv2sg4ujqyRj1/M4D0RqU3k68GS95E83ILBrMOzaOYWe3ZbVND1
	 mHiN+6KXgdrQyAK4q6JMb2kzL/KGhmCkdL5LWIoQpSAQo5ZoUKg5HgFYMzVV1lL7ScfUE
	 bbk2wGz3ZEjGtCPr29+78asm+/gOCbyotp2l5wXUZWS6cPbkdgTvqvwmshaEDhRlMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ITackWpg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E99A606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 17:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E99A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ITackWpg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796147365;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
	b=ITackWpgwoKahYlu5dgszh45XIucIoQBMHgyitGhGBqSHPaUHG96oJr3GtB6jgJ/EgS8Hg
	f614iMmtczlMUGPMsi/qiEgz55JB6ph5HkMv4YFxDgNHLfLxkQCHvUbJNtec70TWcEqsKl
	iig6FD/dyTS1Qwp+eVhmBoL8Fd+AAKI=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-491-KpJxUEYtMvGBzqSb0Z_zAA-1; Tue, 1 Dec 2026 17:49:22 +0000
X-MC-Unique: KpJxUEYtMvGBzqSb0Z_zAA-1
X-Mimecast-MFC-AGG-ID: KpJxUEYtMvGBzqSb0Z_zAA_1796147362
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4923b9fdd43so8159582f8f.3
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 09:49:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147361; x=1796752161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E/z26ZeobpVpeL+mIkSw0wZjSKkHHZhwoTcLPmgqqbk=;
        b=Vr5B5DzAhSNkbyiJShE9TcopBLtaqt/kmnYEtiwgGDEk44sakWfJvO9j0MjLBthWFX
         wltWndQbBkOzFZqI8pG9BTKDtQGkoRvOMzkyiTLDGm6u9oPHO1tJfN37NnxlbGVw17r1
         PQdqvA+iycxjqHzVWDaD1VARnR3oEUSl89+O6HrV8R5NTgCzQHuUjHB+z+mKPUXoD3ng
         xuOuwvbsQGMeclMtG5J+FcsWwiwLPbyhy2k73UHHRGp7wFMtSkPrFRR/UL43H7b5ryZZ
         0sG65z9BahtUcZMoFdGCE6I6fKOrCp7vAvqCE4TSD23pqcHqztqphKEDlBzyQ2eMoUV/
         R0cA==
X-Forwarded-Encrypted: i=1; AL+hErFJJ+i0r+8vht6kEpIH0qbs5dfdlm/szI1iM/9FtDcLX9JILlAUKGLlfgZnpT+xq3UCBUekJ0Nf2sjLZIKEvg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+CJSj5pWN997KHWtviV83MSgd6a2oy9ii+VOtBUNv6SKh0ozw6
	zT6YqczYXlt5+JIZc2vtVlRGde5uY21FtJIDgCD9omCIRDf1GVmZWBuqVi83Md10cpKIpusubps
	nyDJSYWDZZsZLWDFcIw9BI+xxqfTlg/dyQmrsTUSaRzhUMsBeipyYZBqp1a8mxkMWDJLM
X-Gm-Gg: AZFdTZckc2R3W1AFqPDvetYQ+foh8nwsh1diVlKBQ6yRmDmIZKtsjKtuKMxgwyAX2rb
	5XUalhex6jEaZ13ejSqOYXn9KnNfcs593ruHu83vBYbkehQC7AE638HLA4oFNf5iHITbqBoBxMi
	9k7ORZnfnEMNogO3+QtjPXQB2Y/Qdw7Vo/enCKX71kg6ixYk0A33DAfRsMX1p4cL1KRPz+topUs
	EaTneKXkMBarsfZDfRRmHRANyhq1Dh5zaS/e/x98nQFBrHryoxQcY5vObqAmL1vrtXA0vuH5vvq
	tJSBu6PK2kadV6ZET9RIcQIBOBEus93o9L5RO1J+ry0ujQKgwDBrqrkTmGi4ieqa+wywlVDTcsb
	vlg6z8P2pb0Va6F21tOHd82t6VqV2ZCCL360gsoNWsQ==
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr70805475f8f.16.1796147361504;
        Tue, 01 Dec 2026 09:49:21 -0800 (PST)
X-Received: by 2002:a05:6000:990:b0:493:ec0:861c with SMTP id ffacd0b85a97d-4abb0c5d53fmr70805433f8f.16.1796147360855;
        Tue, 01 Dec 2026 09:49:20 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1529:2e00:86ec:bef7:c309:ba1f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm69680773f8f.7.2026.12.01.09.49.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:49:20 -0800 (PST)
Date: Tue, 1 Dec 2026 12:49:17 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Igor Skalkin <igor.skalkin@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, Eugenio Perez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Vasilii Ianikeev <vasilii.ianikeev@oss.qualcomm.com>,
	Aiswarya Cyriac <aiswarya.cyriac@oss.qualcomm.com>,
	Anton Yakovlev <anton.yakovlev@oss.qualcomm.com>,
	Trilok Soni <trilok.soni@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
Subject: Re: [RFC PATCH v2 0/7] virtio-usb: add dual-role virtio USB driver
Message-ID: <20261201124846-mutt-send-email-mst@kernel.org>
References: <20260924160907.145405-1-igor.skalkin@oss.qualcomm.com>
 <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <cover.1796144390.git.igor.skalkin@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: G7yviywN-OKBUJgLsxhL3skg0kxtsJn43kGBOymKVGs_1796147362
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 01, 2026 at 06:35:29PM +0100, Igor Skalkin wrote:
> This series adds a driver for the virtio USB device: a dual-role
> paravirtualized USB controller. Each port of the device is either a
> USB host controller port, backed by a per-port HS+SS usb_hcd pair, or
> a USB device controller (UDC). Dual-role ports can switch between the
> two roles at runtime, and the switch is exposed through the USB role
> switch class. This is a device-driven role switch, not USB OTG:
> there is no HNP/SRP, ID pin or OTG descriptor involved.

Thanks!
Process: pls start a new thread with each revision, not as reply
to old one.
