Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227602;
	b=hkWQhCNFyEuZbm2HztL996bCV8jw5VKfQhdSJfP8NKWbKy4zIGRU5PUfLHn+nm6nwIOv
	 o6SYwBZlqNqlwsWk8SAHMwhkXO1Wa32hAyUxuVsIEIxT3aIyStrh7GObDvlCmjuvq8hmE
	 30lH8tpPpEehAkXxIymOK01Q69++Rak62BVL35dc7Z30q6EjhtAJvAAH4SCsijnbqx9ji
	 BaYUuymNa6Le9c9BxffI35TQqVq5iM12nl8NMkmrq1Le1mrc8Y50A3s5MogJ9fqcuT+lk
	 ScW0sHms+34SLo1a12Qf9Vx58W9VfxAQxOijq8qYjVZuFsQzeeY/DzA+WsHdUN3l0fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227602;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Level:X-Spamd-Result:X-Spam-Score;
	bh=KbMf/ZkHIWIJNrk+LIgqc3eBNEYfd8mWuVehe7otq0Y=;
	b=IRhKY2Wr3AB9UxWjtlnhMG28IemjeBYaAnh0woQz4JnpHi8bu1M8hrYJio2+dmUv8x+v
	 WsUXPPdQuPNyKvizmgGoba4r758IyhdjveQXUba4m0B2HukMQnZPotSXvPvBkxxMzFvs8
	 RN9uQCFHAfHGfGEnkwJJgK2HxUvG3lxnh7M4YIUbrf+FmcjfiMu8pLzeIz15LNKUo3LTG
	 p/55M7epH42CZDRD+YJF3T7Pjyp0xnQiH2/qrS4oi6yowy6VZUqVJbuPAmqdg0ob33AMB
	 JJXoviMBpUYjEvPYZTfntZMW+g6mvSS6TpcDzHtYQchN7ZCqnDYvOPCReNREjCFaIew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AjRNzqB5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6VsD98IT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AjRNzqB5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6VsD98IT;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381D2606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 16:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 381D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AjRNzqB5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6VsD98IT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=AjRNzqB5;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6VsD98IT
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6E3112030F;
	Wed,  2 Dec 2026 16:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227600; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KbMf/ZkHIWIJNrk+LIgqc3eBNEYfd8mWuVehe7otq0Y=;
	b=AjRNzqB58YP4kOUuHXmLX93SYY7aOAF1Ev0Wzsk2zPRT+33yzE5Rv4MRcgM3Zuza/fVjXI
	Wj2+g/apf8qsWvfwratKvW7h8lpNaaZ3tLqY6Sej68G4zuXmsWdPoUnmWk/a1m4Jt+jJra
	+xRgyIW3w8xpsNyycLjFfHzpQf81JRg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227600;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KbMf/ZkHIWIJNrk+LIgqc3eBNEYfd8mWuVehe7otq0Y=;
	b=6VsD98ITMOFJEzjLXB4iOPHM7pfro9CrInwDPGA/AgT3knvAYuC0FxifOxvxVnxpBc7LQ2
	tsrq1C1gbExSo5CA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796227600; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KbMf/ZkHIWIJNrk+LIgqc3eBNEYfd8mWuVehe7otq0Y=;
	b=AjRNzqB58YP4kOUuHXmLX93SYY7aOAF1Ev0Wzsk2zPRT+33yzE5Rv4MRcgM3Zuza/fVjXI
	Wj2+g/apf8qsWvfwratKvW7h8lpNaaZ3tLqY6Sej68G4zuXmsWdPoUnmWk/a1m4Jt+jJra
	+xRgyIW3w8xpsNyycLjFfHzpQf81JRg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796227600;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KbMf/ZkHIWIJNrk+LIgqc3eBNEYfd8mWuVehe7otq0Y=;
	b=6VsD98ITMOFJEzjLXB4iOPHM7pfro9CrInwDPGA/AgT3knvAYuC0FxifOxvxVnxpBc7LQ2
	tsrq1C1gbExSo5CA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1A9461348F;
	Wed,  2 Dec 2026 16:06:40 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 1+2nOA9CEGtSSAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:06:40 +0000
Date: Wed, 02 Dec 2026 17:06:39 +0100
Message-ID: <87cxrjwttc.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>,
	virtualization@lists.linux.dev,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: virtio: report device xruns from the pointer callbacks
In-Reply-To: <20261130124434.474178-1-ericcurtin17@gmail.com>
References: <20261130124434.474178-1-ericcurtin17@gmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_SEVEN(0.00)[7];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30

On Mon, 30 Nov 2026 13:44:33 +0100,
Eric Curtin wrote:
> 
> The pointer callbacks stopped checking xfer_xrun when the ack callback
> was introduced, so an xrun event from the device was never reported.
> Return SNDRV_PCM_POS_XRUN when it is set.
> 
> Fixes: fe981e67568c ("ALSA: virtio: use ack callback")
> Signed-off-by: Eric Curtin <ericcurtin17@gmail.com>

Applied to for-next branch.  Thanks.


Takashi
