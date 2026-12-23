Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798062987;
	b=tYJtUfwfX0QodgMtjhA33AiUwPL2d59GqIhO0whXBwzblIjeBAu0UpkplL1K5QLfR2nA
	 nGtEEw5fZoFuQM6QlyaQJV3A7egzcVCDzep2qAZLMWVN0whttdWLtSC/WDganVCJTq3x4
	 vc21gpfQjkZ2wIwglwrNxGTl74E4Y2WH5XhT3sRNbf8rMLpO3KOqdHHb2FnsNR6WtvrJy
	 LX7bFy3lvaKEW74ID6QwIfiPSrStXWUbIwJx5BCstq1OMicsJYXTm0fHGj2Ypl9wAFBjR
	 b2288b6SSkb4KPVJeTPQEa05nu7D/Q+Ee6VNl6wxga8nN42MjTPPPnxa3CRdXr/H65Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
	b=RFxcKWnE2L1tJ+ZztezW77hf2Rsq0aWotXWxncINOMgXY2ihtmN3ZK7brKZ0eEqdXldy
	 8kFISDUaJEqsTjVhZ3NYmtP8NIz9SMOVJPkPsnyZVigV6cnMO+fmEOB9FA+C8U6jkxyOz
	 U9Ispy3ejv8R6cWpDnfXyDSt6MXVQVWIymcyXWXsBKAvm6bjE4zWX282SZog0S07RSgYt
	 SZCzkRSwK/kRRi6t4PYMNg9TaxC6wgDVT/7aXUFUUB3WaOEQkorrAfE+XsVawr/BfRsiR
	 0UJqQFbZPLD21z/gX/xZ9/wSfH5CjvSVPfT9lQQ5dVbu+cwM5Zkdvau+T6RlP+LZROA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1zUsVZY;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1474606A333
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 21:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1474606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1zUsVZY
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56075a8ef5cso21552121cf.2
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 13:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798062986; x=1798667786; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
        b=T1zUsVZY5NDIpPkaJLuQk83OxqoTMUhTOniDxVmj3AZXUdEiYa4HD9GLZi2U9mEHzf
         rjjw/IqiT3Azru1dHNdAWm1n4qBfjJFcnfK8aGyd30cfxi7PiYkOKyYMOOnCORatutPh
         Uv1g6uDlEneTM5u+7MVT1d/Q6Uq1cCs3AuyO6U/IALpKqtdSyto+PQtPGgIPFClW6sdd
         Fw5P8l6YD+PsLbAmI+39O7GBPS1ZOxN2/Lk3T9osYjNIUVBQON00X4Aty+xkD/i3TBfU
         R9fBsRdQJnT2rlf1Z+5AGYPmF6RauNGmNkHwMiHuS3+DrJI1VX7DTZYKy9xm3lZPBpaV
         B1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798062986; x=1798667786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7mcoaN5SvLpEYzh62VbJsTkiFQ3j49G+fsIyVjIdKo=;
        b=eUdj3fxKq/IFWevwfsEO46Dct7K901PMQxh4O9l1UcmzXf/sH1JticnbOtxMzBOwiH
         R0AXNSuWy0o3CCGIfLwyN5OppHo0BHXNP0jTcFq/1PM+HDV3Lx8XiVKPpIoPmyhqNEps
         BSMNNW/OxauLbSGdG2LEUQ/gLb2b+K8vWX24sXKsAa8QysIkyikFgOvcddPu9q4QMF8Q
         A72/j4njAK0BANcl5nYNE1iDr7+PsFYgAYqxFypaccCNee8IiC/iy3gCntoQfwN9B9+9
         765AD9E7O5tpjkgcjfrxvp1hoKkGvQRLlqK3OOZoghi2fMRKEKBZNdpW8XzCrO9aMZgQ
         Tu2Q==
X-Forwarded-Encrypted: i=1; AL+hErHR6+Vv4wKMK+SZH82QhkTsxNSJUFzlGcug0QYooCeSEaIvaChMucdtOrEpVnJCom0Qf1ZMGx+uirsImZAQug==@lists.linux.dev
X-Gm-Message-State: AB4q+uHgO3BGuxq87HkmJZjRrZhnbRd+YdPeBvjX3blI8PGg9lh5rUCX
	dHrMDT0tmk0VIlBO3rk3KCAHLp15FFWKJx457wdlI7KAimTquo87Cwj9
X-Gm-Gg: AZFdTZfcBQ0PzxQpQt/rSFDMFXa1P7YZlf7fEAEhjT2nMmExmZQp2bRIFKT/+WZ4Ced
	/JgJAlsg6eTr89ixtNJahJ/M2kSnRVpr6p1ZHSIo3FYiDwbR5R1ymWXTg2YQyX+eyKpW1vUDNXT
	9s/9VOGFxLZ3zNO2B57bUIf1DhhxbRHvtR7y2oBVTNbspnKOrKFvWRPp/hiBfrL1yn0LLzGPDC4
	ttYFZClofHNXlDCe/wTaRK+6RskniMicYwIbvkiD+S5hVrKW5rGL+Qz15H9H/VVqdpznlVM9kOt
	DTwr+B2wZuyMrTNr2m1bqTV+RGgJUEN08+zQCHgWdbyVYP+e8JftO6YZygRToBSKzGdI40QGsXB
	muTm64eaiwIQbiZ1bW/PB1OIzHkxNueBrk8aHs6llM3kuI1usZ+zbuTeCqHQg/pwBaplsjGH2YO
	LUW/J8tzJWk433PzjXaiTAn1Q48OLOLV9vc0uGKKSaJUlz4+3jUHa02wQTeUezUZLvxHiZK7Aj3
	wxXbiLaMcOhTtMz5kevEBT7xqyHYLwta2YY1K2UhI7yGKD8zeaaqDJOXjEXxvuH0uPDObd6Mrw2
	0zhJ9HtIF7XZ+M6BNx3VHfjP92JyRfG62hfHJhN0sCHg+P8N
X-Received: by 2002:a05:622a:1794:b0:560:856a:6bd6 with SMTP id d75a77b69052e-5608f4d7fc3mr109157391cf.46.1798062985730;
        Wed, 23 Dec 2026 13:56:25 -0800 (PST)
Received: from localhost ([2a03:2880:ff:46::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm127942411cf.2.2026.12.23.13.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:56:25 -0800 (PST)
Date: Wed, 23 Dec 2026 13:56:24 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>
Cc: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayxDiGC89y9PwsTo@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
 <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
 <ayW2bH0v6IQFuned@devvm29614.prn0.facebook.com>
 <ayjsifAxj3psIYX8@sgarzare-osdev>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayjsifAxj3psIYX8@sgarzare-osdev>

On Mon, Dec 21, 2026 at 10:13:47AM +0100, Stefano Garzarella wrote:
> On Fri, Dec 18, 2026 at 02:40:44PM -0800, Bobby Eshleman wrote:
> > On Fri, Dec 18, 2026 at 10:03:35AM -0800, Bobby Eshleman wrote:
> > > On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> > > > vsock network namespaces let a host put each VM in a namespace of its
> > > > own. A guest has no equivalent yet. It has a single G2H device that
> > > > cannot be assigned to a network namespace.
> > > >
> > > > This series lets a guest move that device into a network namespace. A
> > > > new generic netlink family, "vsock", supports the command
> > > > VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> > > > by fd or PID, or else to the namespace the request was sent from. The
> > > > namespace's existing ns_mode then decides who may use it: a "global"
> > > > namespace shares the device with every other global namespace, and a
> > > > "local" namespace keeps the host connection to itself. The device starts
> > > > out in the initial namespace, so until the command is issued global
> > > > namespaces see no change, and local namespaces still cannot use it.
> > > > There is no explicit unassign as assigning the device back to the
> > > > initial namespace is equivalent.
> > > >
> > > > The command requires CAP_NET_ADMIN in the initial user namespace, so
> > > > that an unprivileged user namespace cannot claim the device.
> > > >
> > > > Connections that can no longer reach the device after a move are reset,
> > > > so that a namespace which has lost access cannot keep using a socket it
> > > > opened while it still had access. They are reset the same way as when
> > > > the device is removed, so to the old namespace a move looks like an
> > > > unplug. The assignment holds a reference on the namespace, so deleting
> > > > that namespace does not move the device; only another assignment does.
> > > >
> > > > Because a move looks like an unplug, swept sockets share two known
> > > > issues with unplug and replug: connect() can fail with ECONNRESET and
> > > > leave the socket SS_CONNECTED, and shutdown() and credit updates can
> > > > still be sent once the device is reachable again. These will be
> > > > addressed in a separate series.
> > > >
> > > > A socket swept while connect() sleeps hits the same connect() vs reset
> > > > race as on unplug, which is fixed separately in net. This series builds
> > > > and applies without it:
> > > > https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> > > >
> > > > Transports opt in through a new netns_assign_allow flag. Only
> > > > virtio-vsock sets it here, because it is the only guest transport
> > > > that I am able to test against.
> > > >
> > > > Based off of Stefano's original series:
> > > > https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> > > >
> > > > Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> > > > Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> > > > Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> > > > ---
> > > 
> > > [...]
> > > 
> > > @Stefano, @Michal: do you want to give this version a look or do you
> > > want me to send out v10 with the Sashiko changes?
> 
> Really up to you. I'm off this week, but I'll try to provide some feedbacks
> if I can. That said, it's top priority for me next week to review this or
> v10.

Sounds like a plan. Looks like it'll be this one since I missed the
window.

I'll be off next week, so talk to you after the new year!

Happy holidays!

-Bobby
