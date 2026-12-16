Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408731;
	b=v8tmzmsur55IhZ8JbRC7kLuaztxHN8znc3tJ+mrU9W2FeoJLGXjXntqIN3Vsf/bBwvor
	 /VxDPLJhLGoi5WnNTMNeAEe5LjaBQmmEL7Q26dC2p0Axe9Awl33gAFrgpC8ujODUqNOnq
	 yI+znkgC4EADkVkbn1TiSXR3m43RkWITfed1cChH30Gm9ETbtxgAzCW/NIT28WLoqF5+D
	 JETtdBgL3fJMkAuTrTqsdLkBSm+LOgslo6ebpcUhKfESDYb+bNsx83F29M2jH6SO5Tehd
	 +Gpoa8/eIlMmxlx6R1RBgjD3R5lHbFeQRS58ULPkx35oSgiGkOXy641q67fBqELeSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408731;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
	b=wiCnnsa3rkbtp2MF/Sp0PRSTwv/Qj21mKJ2XfqT7QoZQODuWqqF/KmY0ZTmI8TvCnPF8
	 orayI35p2yImeejhYPgu/9/7CE22SbieX15B9BIJEmqH0wX4FPPF4GDt7uPnWigO8CIbE
	 W1hPgmjqQmIa/bNSJ5UH64ATz1dl/SvMNwXk0AWsB9up0wjk0ron6Jxfw3MJgRVbqNNMJ
	 SRilyWDnuZrcrts8feSkpM3PFRV9i8RsrwPVnw/RZ2k3iratZADPWsR6jElgfou3Dxwjs
	 8tjQGfQWSJ72eUbxYFknCFAITFTqOF8xoa3IqwrXASMSNH7JbDdv3o0Hat3fVukLGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VyBOyfTb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 936C3606A691
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 08:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 936C3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VyBOyfTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797408729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
	b=VyBOyfTb/L8jhCG85U70W8Kv9cnO2gz18tz2090Y3OI6zCKmMJ/5S+ZT3cI8T8rJFXmyxX
	ThMtxfKE8FIRazs9aduV76Lg3d9yFtBwmAzJywjaARwcLtn3gUaxfNKfkITh1yCfetHEJS
	p18vX0R8tH4gAW+weWHNBV+oTzYpjeU=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-265-70B1wYf_OmSgwzUi5C0YIw-1; Wed, 16 Dec 2026 08:12:07 +0000
X-MC-Unique: 70B1wYf_OmSgwzUi5C0YIw-1
X-Mimecast-MFC-AGG-ID: 70B1wYf_OmSgwzUi5C0YIw_1797408726
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso1414103f8f.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 00:12:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408726; x=1798013526;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G+Xcy8hFasluYVzlxTdcujjTN6s4PJsNIkSKAra5Vgk=;
        b=d5GBTDOQ0UFpunXPQjHctZ7TZFUxfcKs8tQV/ynzAlhaKJJdK3fVie1Bt21BpB88ui
         5qkL+AvZ3pXMZK7DA9w3N2GCZprSlbvNoloYfC11WKGFx6dJvYUuKGFrB+UUgitRYzKP
         Kda+FQcVHML4GMME+MrGHwgjsZYbJ6/e0opigtAR4bephLQU5AYAj1JcHXoTZ2exqYmi
         1iXAvuP9/jtODw34gqXV9wrFSgiJ3GkN84M4C6iB7428O9qqZWkpZ/Vc7pIpljxzQqkV
         V7/G+qs/yIMfcKbicnNkV8YlbmlW4CSZnysfvFk7xNSKERmFTXTtQeLeKWqGNRYZR07J
         MzHw==
X-Forwarded-Encrypted: i=1; AL+hErFzjJH0YoFbV5Ua353p40I+SQzPgGrJls6QrsiJjaPN7mgf8iXhn2SQuc4WFKaK3i9gdxeX+e01YVLxkvPhYg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFbB5cfZ75zBme2orbhWRH3QF1VmH2yoq5jfBbpOqU8qfPMfsdT
	TX3P7VQL58gXZoRlQ8LM/mEEj3Pi0Ua5uv9ytz7niIg6p3aq5XrACEHcBPHov6IJy6y7Af/Rvm7
	9omWO6h+77cuqbMTa5s5Tnvi6cBSwnARJq5dMH2omWRKKQ1Inj2nEYiVXydHUs6lOkjlb
X-Gm-Gg: AZFdTZcvSg2xkH7Fd3c6ykKyONjJFFFE072pZSP098GMjv7xsN/eI8e+YfYaZ7Dg+aK
	34dKqsJR6gxLcCY3LYrFeRIDPmmTKVDhfGR5smzp03WmknIi9HfPKGmwYQNDt6X5gXitxmwSQYF
	wgj/ar4tCpGa+5Do6jYl0QkJeXDkdU4IRaGjlTJCI1XydJO4255v8TVLx1MjUrdzQScc5P4k4p3
	nWHNtaNWYlzSCkxLjptmZqI6l8NNQ/pKzUNbVDXPCk6cILBgs7g28nc8yBSFVU9mUULiseJfYjx
	dT8sJA+ehOMP/lYV1ZA8IhQvXUx9Dg+Dns1YmdB8NthZCfeCjhqZXGCX3snaeX+IC0dK5ehzGFp
	TAdvaOnJ/UyZAG/XY+HxbzQQ3AezrY74dnmfwDuoG8vAaLjVGn0FYheSInFm+Ww==
X-Received: by 2002:a05:6000:26cd:b0:4e4:e549:2317 with SMTP id ffacd0b85a97d-4ea7ecd26bemr2539485f8f.10.1797408726410;
        Wed, 16 Dec 2026 00:12:06 -0800 (PST)
X-Received: by 2002:a05:6000:26cd:b0:4e4:e549:2317 with SMTP id ffacd0b85a97d-4ea7ecd26bemr2539413f8f.10.1797408725842;
        Wed, 16 Dec 2026 00:12:05 -0800 (PST)
Received: from sgarzare-redhat ([94.32.41.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e8c5sm3961350f8f.18.2026.12.16.00.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:12:04 -0800 (PST)
Date: Wed, 16 Dec 2026 09:11:59 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: sashiko-reviews@lists.linux.dev, Michal Luczaj <mhal@rbox.co>, 
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Eugenio Perez <eperezma@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayJGHRVDJ-4Q4jwv@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <sashiko-outbox-271911@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <sashiko-outbox-271911@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: udeZv5GTl7dPCyUJ263vpHH2_i_xc9-GwBTrVBHZnRo_1797408726
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 02:48:02AM +0000, sashiko-bot@kernel.org wrote:
>Thank you for your contribution! Sashiko AI review found 5 potential
>issues to consider:
>- [Critical] vhost/vsock: TCP_CLOSE in reset_orphans bypasses
>  vsock_connect() guard
>- [High] vhost/vsock: missing Signed-off-by trailer placed below
>  tear-off separator
>- [High] vhost/vsock: TCP_CLOSE in vhost_vsock_reset_orphans() strands
>  rx_queue data
>- [Medium] vhost/vsock: sk_err ECONNRESET with TCP_CLOSE causes
>  inconsistent recv/poll
>- [Medium] vhost/vsock: lockless sk_state write races with recvmsg() and
>  sendmsg()
>--
>
>commit 00e46cb89929cfb3e748db26cce5bf552e669d92
>Author: Bobby Eshleman <bobbyeshleman@meta.com>
>
>> vhost/vsock: do not use SS_UNCONNECTED for sk_state in reset_orphans
>>
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>
>[Severity: High]
>The Signed-off-by trailer was placed below the "---" separator, so it
>was stripped from the commit message when applied.  Move it above "---"
>alongside the Fixes tag.
>
>> diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>> index 88a310390eb0a..fd224f7681d92 100644
>> --- a/drivers/vhost/vsock.c
>> +++ b/drivers/vhost/vsock.c
>> @@ -789,7 +789,7 @@ static void vhost_vsock_reset_orphans(struct sock *sk)
>>
>>  	sock_set_flag(sk, SOCK_DONE);
>>  	vsk->peer_shutdown = SHUTDOWN_MASK;
>> -	sk->sk_state = SS_UNCONNECTED;
>> +	sk->sk_state = TCP_CLOSE;
>>  	sk->sk_err = ECONNRESET;
>>  	sk_error_report(sk);
>>  }
>
>[Severity: Critical]
>Can setting sk->sk_state to TCP_CLOSE here bypass the once-established
>guard in vsock_connect() and corrupt vsock_connected_table?

This seems fixed now that we have a2966c7be52f ("vsock: only undo 
SS_CONNECTING when connect() fails") right?

>
>After VIRTIO_VSOCK_OP_RESPONSE, virtio_transport_recv_connecting() sets
>TCP_ESTABLISHED and inserts vsk into vsock_connected_table.  If
>vhost_vsock_dev_release() runs before vsock_connect() rechecks sk_state,
>TCP_CLOSE misses the guard and resets sock->state to SS_UNCONNECTED:
>
>CPU0                              CPU1
>vsock_connect()
>  schedule_timeout()
>  (OP_RESPONSE sets TCP_ESTABLISHED,
>   adds vsk to vsock_connected_table)
>                                  vhost_vsock_dev_release()
>                                    vhost_vsock_reset_orphans()
>                                      sk->sk_state = TCP_CLOSE
>  if (sk_state == TCP_ESTABLISHED ||
>      sk_state == TCP_CLOSING)    <-- missed
>  sock->state = SS_UNCONNECTED    <-- still in vsock_connected_table
>
>Retrying a non-blocking connect() on vhost_transport followed by
>shutdown() clears SOCK_DONE while vsk is still linked, so a second
>VIRTIO_VSOCK_OP_RESPONSE calls list_add() again on vsk->connected_table,
>corrupting the list and leaking a socket refcount.
>
>Retrying connect() on a different transport frees vsk->trans before
>vhost_vsock_stop() and vhost_vsock_flush() drain in-flight TX skbs,
>causing a use-after-free or NULL pointer dereference in
>virtio_transport_consume_skb_sent().
>
>Because sock->state is back to SS_UNCONNECTED, listen() also succeeds
>while vsk remains in vsock_connected_table with a transport assigned.
>
>[Severity: High]
>Does unconditionally setting sk->sk_state to TCP_CLOSE here strand unread
>data in vvs->rx_queue?

This seems introduced by mistake when we switched to TCP states.

Should we do something similar to virtio_transport_do_close() and change 
the state only once nothing is left to read?

>
>In __vsock_connectible_recvmsg(), sk->sk_state != TCP_ESTABLISHED with
>SOCK_DONE set returns 0 (EOF) immediately without draining vvs->rx_queue.
>If a guest writes data and exits before host userspace calls recv(), the
>buffered bytes are lost while SIOCINQ and poll() still report them.
>
>By contrast, virtio_transport_do_close() only transitions sk_state when
>vsock_stream_has_data(vsk) <= 0 so queued data can still be read first.
>
>[Severity: Medium]
>Does leaving sk->sk_err = ECONNRESET here contradict the commit message
>and leave EPOLLERR permanently latched?

Pre-existing?

>
>A SOCK_STREAM thread already blocked in vsock_connectible_wait_data() has
>passed the sk_state check, so sk_error_report(sk) wakes it and
>__vsock_stream_recvmsg() still returns -ECONNRESET rather than EOF,
>unlike VIRTIO_VSOCK_OP_RST which does not set sk->sk_err.
>
>Meanwhile, a post-reset recv() takes the TCP_CLOSE early exit in
>__vsock_connectible_recvmsg() and returns 0 without consuming sk->sk_err,
>leaving vsock_poll() reporting EPOLLERR indefinitely.
>
>[Severity: Medium]
>Can the lockless write to sk->sk_state race with vsock_connectible_sendmsg()
>and __vsock_connectible_recvmsg() and return spurious -ENOTCONN errors?

Ditto?

Thanks,
Stefano

>
>vhost_vsock_reset_orphans() runs under vsock_table_lock without
>lock_sock(sk).  Previously SS_UNCONNECTED matched TCP_ESTABLISHED, so the
>store did not change an established socket's state, but writing TCP_CLOSE
>now races with lock_sock(sk) holders:
>
>CPU0                              CPU1
>                                  vsock_connectible_sendmsg()
>                                    lock_sock(sk)
>                                    peer_shutdown & RCV_SHUTDOWN == 0
>vhost_vsock_reset_orphans()
>  vsk->peer_shutdown =
>    SHUTDOWN_MASK
>  sk->sk_state = TCP_CLOSE
>                                    sk->sk_state != TCP_ESTABLISHED
>                                    return -ENOTCONN  <-- instead of -EPIPE
>
>In __vsock_connectible_recvmsg(), the lack of barriers between
>sock_set_flag(sk, SOCK_DONE) and sk->sk_state = TCP_CLOSE also allows a
>weakly ordered CPU to see TCP_CLOSE before SOCK_DONE and return -ENOTCONN
>instead of EOF.
>
>Because vhost_vsock_dev_release() calls vhost_vsock_reset_orphans() before
>vhost_vsock_stop() and vhost_vsock_flush(), virtio_transport_recv_pkt() can
>also read and write sk->sk_state concurrently.
>
>-- 
>Sashiko AI review · https://sashiko.dev/#/patchset/20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com?part=1
>
