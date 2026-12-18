Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617019;
	b=IP3n0DNbGzujlAq0MJA5Oln3eFGUhq1y8LGue8CQJ8Uqsl0cftF6wRITE0auNKrD1GUJ
	 U3KaSSbBNdbQloYungDJHBWJ3FVZH8HSDI1uCDa7ZcnE0Bjqoh3Mu5nnUo+wBQHOidV2M
	 Qq69EiKglv0mM43KOGYqkwUbmRV1RtuByYVsY1CrUv7975gdL1h4IRm816b3YC4b4pGIq
	 UX263wDmi9uPdXMXRVdstmx9E8uGzkOvMmrPIcEqAKz8lf94mLYFNrJKB4MDD4LFaY+cU
	 QjrOwqkImr0C25IwQ7DNllaFo2XkWEMMfnoMaZp+b/kTgmjUOyWwHmQxnCZF0Qyp2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
	b=16nm0rzBBrA8qkMHYdEEEM1bbmLqjuw7FknLORmyhCbhfLRbEgOUfEtvrZ0XRJs1Tgqe
	 8wGydYnn+ugaASgMfh3t9dGfjCEmwl2OiYhkJ5CTm+4ntZUiW+UJRDRXzPtrZybXUEYOT
	 3weeejjKYzewpJ3Tfj5Chce8tDLhIAmsMPMHyXP+x6uA+4Myqaoilm45m4KP5ywSQY9hT
	 vey9KiGG6WYbzKY6nxhqCy2ss+fKBCJ7eqA0kBKuSCnIEOD3mG9zBbCRwjZnngDhe2Afy
	 jtNpgD7QEFLLCjB15f255s2UI6ZqGuurvyhmAgQBzCY3w1JZKRZS5H6C6p55QWVvSzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd93VNW9;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6088606A334
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6088606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kd93VNW9
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d26094beso20520167b3.1
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 10:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617018; x=1798221818; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=Kd93VNW9DJo07LVHxvIfJbnoEePhnwNE3DbDbgOT1D2pkbakePgw5i+UxCQFgzgXKv
         Ahgv3+BhEFV6NcvCyC4sOOo3vNcICQColJHnGM80XaAAC0jrM3Dy11U68ztLuObZYgYx
         G/JeGGr2iBfOHXfhE9SRq4vmHwtYJ2VvHEEyQrK0a9WoHTdpd5w1fjW+ORZKkpAepPYz
         /C20qGx3iYyIDLtt9H9XiYdUvkSUGTINOp3M7Ph+Bra88jyux5k3/TkKNCzPP9+iBU0L
         ZibnkzyPIkCLZYYa/be9G56jVC/mPgePoRwepWIgf2kmnQMunYbaDEzG3Hy04JIDYIu+
         PIwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617018; x=1798221818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=H60QZXH6+5Azh7tuzD5we/HmDyOZc10TtiBMwKPDARmugOza3dutbHnMhStQnEKoHi
         2qTJyTmcVU9a3Ehc62qsDVfdUUwVVMiWa0upmzxcxNWaSoUFrsbjt9j9rJM5652lt0RT
         UJ/vF3Lu8JZD8aXHoFiAIyhJGBNJdcCHOgm/Ga8WfCuMgJnAUPSsRgUknRt89iPV1HVG
         rPfZ2KNqVOVTmrbwir5kBLlny4Vh3UYW3gyc4pnr/tqBS+Xt+OlC3D+t0bB0F9b8tNDK
         55uRY4Tal407Krpcciw4RNeQT5WUoS7bWTrgBbpAl66+7liylL/VVkIQFo/vHwiUPEGW
         bZcg==
X-Gm-Message-State: AB4q+uFYoopGhkMb1clO06dn1FbgvsU+tqj3IKF98TwLReHxXcKuSTuN
	Hr2gHEfQJV/YffZW6K2sU4pHiqLxGFyYjYOhTxrZu6fqKj2vKBMz2uiD
X-Gm-Gg: AZFdTZeEesA9EDmyggyauaBbjktuMHph6/dIxDfSO2qORb3wVt+ZAcDmzbEtHY2V+ex
	gpSKvvHGClhY+NnER+vxs57WduaXgsNP7Oe9JJLHgU9vFrAXFfV1s1H04uorYJ8N9agc99tZLVF
	xQp59ecEvYT+hlQymDh7MpsbR45S/zLawUfT8HCpsJ1S7Fn6auSGNRfw+HY+3bNTikRMoarScUA
	BoSByo1ollu0Hcf4xNXFZoNxvKC7iRrpWENvtYXXadd02h0tXjRDMDzY0tPG10vi4pWWDKTNpGa
	KQKGTobuFKgsIwtkWm58rs2Yg/5xeUgLWrUFXb93HHf4M4Gw7at2wzXE+NtCdXjOA6zaLsRv0fK
	u27rtjCZmX628TPsx+feeaAGYp0UgBgMJIP0k95L8qtt0LoA5Dwq/xolARfBkmjxB+SaAv/V+PX
	oTdpbnj0ACE9DTIggeEJBk8QbvFp8w82fYBsfQah1K3iSLZJxWPJP8JVcx1LleyRoff2Ic0VawN
	3g1X0nqhjZE5Jr2ocYxGHqcRSMbJiG10dFNOlCooUakbn1NA5coQYAc9/P6Xua9TFLo4CxEOrzf
	8Zz3OvqZLFPZ7YvnnC3wHW5O0kf/uGz7oXA1mk9r4TaFnrwL
X-Received: by 2002:a05:690c:e687:20b0:8b4:f326:c4ba with SMTP id 00721157ae682-8b7d86ae108mr20049797b3.9.1797617017227;
        Fri, 18 Dec 2026 10:03:37 -0800 (PST)
Received: from localhost ([2a03:2880:ff:43::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm76373486d6.11.2026.12.18.10.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:36 -0800 (PST)
Date: Fri, 18 Dec 2026 10:03:35 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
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
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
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
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>

On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> vsock network namespaces let a host put each VM in a namespace of its
> own. A guest has no equivalent yet. It has a single G2H device that
> cannot be assigned to a network namespace.
> 
> This series lets a guest move that device into a network namespace. A
> new generic netlink family, "vsock", supports the command
> VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> by fd or PID, or else to the namespace the request was sent from. The
> namespace's existing ns_mode then decides who may use it: a "global"
> namespace shares the device with every other global namespace, and a
> "local" namespace keeps the host connection to itself. The device starts
> out in the initial namespace, so until the command is issued global
> namespaces see no change, and local namespaces still cannot use it.
> There is no explicit unassign as assigning the device back to the
> initial namespace is equivalent.
> 
> The command requires CAP_NET_ADMIN in the initial user namespace, so
> that an unprivileged user namespace cannot claim the device.
> 
> Connections that can no longer reach the device after a move are reset,
> so that a namespace which has lost access cannot keep using a socket it
> opened while it still had access. They are reset the same way as when
> the device is removed, so to the old namespace a move looks like an
> unplug. The assignment holds a reference on the namespace, so deleting
> that namespace does not move the device; only another assignment does.
> 
> Because a move looks like an unplug, swept sockets share two known
> issues with unplug and replug: connect() can fail with ECONNRESET and
> leave the socket SS_CONNECTED, and shutdown() and credit updates can
> still be sent once the device is reachable again. These will be
> addressed in a separate series.
> 
> A socket swept while connect() sleeps hits the same connect() vs reset
> race as on unplug, which is fixed separately in net. This series builds
> and applies without it:
> https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> 
> Transports opt in through a new netns_assign_allow flag. Only
> virtio-vsock sets it here, because it is the only guest transport
> that I am able to test against.
> 
> Based off of Stefano's original series:
> https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> 
> Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---

[...]

@Stefano, @Michal: do you want to give this version a look or do you
want me to send out v10 with the Sashiko changes?

The only kernel change in v10 will be the tap device net (pick
sock_net() for tx, the device's net for rx).

The rest is other odds and ends in vmtest.sh.

Best,
Bobby
